From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nixosTests.nginx-sandbox
Date: Fri, 20 Oct 2023 09:36:56 +0000
Message-ID: <262251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262251
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's many of these

```
vm-test-run-nginx-sandbox> machine # [   47.753580] nginx[1142]: nginx: [alert] detected a LuaJIT version which is not OpenResty's; many optimizations will be disabled and performance will be compromised (see https://github.com/openresty/luajit2 for OpenResty's LuaJIT or, even better, consider using the OpenResty releases from https://openresty.org/en/download.html)
vm-test-run-nginx-sandbox> machine # [   47.756064] nginx[1142]: nginx: [alert] failed to load the 'resty.core' module (https://github.com/openresty/lua-resty-core); ensure you are using an OpenResty release from https://openresty.org/en/download.html (reason: module 'resty.core' not found:
vm-test-run-nginx-sandbox> machine # [   47.757756] nginx[1142]:        no field package.preload['resty.core']
vm-test-run-nginx-sandbox> machine # [   47.759275] nginx[1142]:        no file './share/lua/5.1/resty/core.lua'
vm-test-run-nginx-sandbox> machine # [   47.759924] nginx[1142]:        no file './resty/core.lua'
vm-test-run-nginx-sandbox> machine # [   47.760520] nginx[1142]:        no file './resty/core/init.lua'
vm-test-run-nginx-sandbox> machine # [   47.761171] nginx[1142]:        no file './lib/lua/5.1/resty/core.so'
vm-test-run-nginx-sandbox> machine # [   47.761799] nginx[1142]:        no file './resty/core.so'
vm-test-run-nginx-sandbox> machine # [   47.762382] nginx[1142]:        no file './lib/lua/5.1/loadall.so'
vm-test-run-nginx-sandbox> machine # [   47.762981] nginx[1142]:        no file './lib/lua/5.1/resty.so'
vm-test-run-nginx-sandbox> machine # [   47.763601] nginx[1142]:        no file './resty.so'
vm-test-run-nginx-sandbox> machine # [   47.764138] nginx[1142]:        no file './lib/lua/5.1/loadall.so') in /nix/store/v4z4x4w4rmj261vw9jcgwyay6ggqsc6m-nginx.conf:50
vm-test-run-nginx-sandbox> machine # [   47.765782] systemd[1]: nginx.service: Main process exited, code=exited, status=1/FAILURE
vm-test-run-nginx-sandbox> machine # [   47.766602] systemd[1]: nginx.service: Failed with result 'exit-code'.
vm-test-run-nginx-sandbox> machine # [   57.906458] systemd[1]: nginx.service: Scheduled restart job, restart counter is at 5.
vm-test-run-nginx-sandbox> machine # [   57.907267] systemd[1]: nginx.service: Start request repeated too quickly.
vm-test-run-nginx-sandbox> machine # [   57.907994] systemd[1]: nginx.service: Failed with result 'exit-code'.
vm-test-run-nginx-sandbox> machine # [   57.911766] systemd[1]: Failed to start Nginx Web Server.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/262251
