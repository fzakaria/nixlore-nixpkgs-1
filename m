From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] frigate: 0.12.1 -> 0.13.1
Date: Mon, 05 Feb 2024 22:37:33 +0000
Message-ID: <286287.c1928360991@nixpkgs.nixlore.dev>
In-Reply-To: <286287@nixpkgs.nixlore.dev>
References: <286287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286287#issuecomment-1928360991
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I run the nixos test:

```
machine # [   25.828757] nginx-pre-start[1091]: nginx: [emerg] "proxy_cache" zone "frigate:api_cache" is unknown in /nix/store/4djm1j9vrwkf81dmv82yci62g0phm68j-nginx.conf:247
machine # [   25.830043] nginx-pre-start[1091]: nginx: configuration file /nix/store/4djm1j9vrwkf81dmv82yci62g0phm68j-nginx.conf test failed
machine # [   25.836714] systemd[1]: nginx.service: Control process exited, code=exited, status=1/FAILURE
machine # [   25.837540] systemd[1]: nginx.service: Failed with result 'exit-code'.
machine # [   25.840213] systemd[1]: Failed to start Nginx Web Server.
machine # [   36.011188] systemd[1]: nginx.service: Scheduled restart job, restart counter is at 3.
machine # [   36.017594] systemd[1]: Starting Nginx Web Server...
machine # [   36.118974] nginx-pre-start[1139]: nginx: [emerg] "proxy_cache" zone "frigate:api_cache" is unknown in /nix/store/4djm1j9vrwkf81dmv82yci62g0phm68j-nginx.conf:247
machine # [   36.120486] nginx-pre-start[1139]: nginx: configuration file /nix/store/4djm1j9vrwkf81dmv82yci62g0phm68j-nginx.conf test failed
machine # [   36.130597] systemd[1]: nginx.service: Control process exited, code=exited, status=1/FAILURE
machine # [   36.131643] systemd[1]: nginx.service: Failed with result 'exit-code'.
machine # [   36.136118] systemd[1]: Failed to start Nginx Web Server.
```

it "passes" though.
