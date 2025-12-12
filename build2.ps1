

Remove-Item -Recurse -Force .\package            # the duplicate tree
Remove-Item -Force spectaclecm-docs-*.tgz        # stale tgz files

npm pack                      # should now show each path exactly once
npm uninstall -g spectaclecm-docs
npm install   -g .\spectaclecm-docs-1.0.7.tgz
spectaclecm --version         # should finally work
