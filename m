From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upx: 4.2.4 -> 5.0.0
Date: Fri, 21 Feb 2025 14:46:44 +0000
Message-ID: <383913.c2674744573@nixpkgs.nixlore.dev>
In-Reply-To: <383913@nixpkgs.nixlore.dev>
References: <383913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383913#issuecomment-2674744573
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe it is caused by something in my local environment. I will try to find out why.

```
❯ nix-build -A upx
these 2 derivations will be built:
  /nix/store/cc6kphigpc1dska7d5zq4gdicbjwpknh-source.drv
  /nix/store/iynk0fpmsnk57dya6hk7s9ykshz0hs9c-upx-5.0.0.drv
building '/nix/store/cc6kphigpc1dska7d5zq4gdicbjwpknh-source.drv'...
exporting https://github.com/upx/upx.git (rev refs/tags/v5.0.0) into /nix/store/r5mr4zsz56f47i96x7zbvdfahl9vkp0m-source
Initialized empty Git repository in /nix/store/r5mr4zsz56f47i96x7zbvdfahl9vkp0m-source/.git/
fatal: unable to access 'https://github.com/upx/upx.git/': SSL certificate problem: unable to get local issuer certificate
fatal: unable to access 'https://github.com/upx/upx.git/': SSL certificate problem: unable to get local issuer certificate
fatal: unable to access 'https://github.com/upx/upx.git/': SSL certificate problem: unable to get local issuer certificate
fatal: unable to access 'https://github.com/upx/upx.git/': SSL certificate problem: unable to get local issuer certificate
Unable to checkout refs/tags/v5.0.0 from https://github.com/upx/upx.git.
error: builder for '/nix/store/cc6kphigpc1dska7d5zq4gdicbjwpknh-source.drv' failed with exit code 1;
       last 7 log lines:
       > exporting https://github.com/upx/upx.git (rev refs/tags/v5.0.0) into /nix/store/r5mr4zsz56f47i96x7zbvdfahl9vkp0m-source
       > Initialized empty Git repository in /nix/store/r5mr4zsz56f47i96x7zbvdfahl9vkp0m-source/.git/
       > fatal: unable to access 'https://github.com/upx/upx.git/': SSL certificate problem: unable to get local issuer certificate
       > fatal: unable to access 'https://github.com/upx/upx.git/': SSL certificate problem: unable to get local issuer certificate
       > fatal: unable to access 'https://github.com/upx/upx.git/': SSL certificate problem: unable to get local issuer certificate
       > fatal: unable to access 'https://github.com/upx/upx.git/': SSL certificate problem: unable to get local issuer certificate
       > Unable to checkout refs/tags/v5.0.0 from https://github.com/upx/upx.git.
       For full logs, run 'nix-store -l /nix/store/cc6kphigpc1dska7d5zq4gdicbjwpknh-source.drv'.
error: 1 dependencies of derivation '/nix/store/iynk0fpmsnk57dya6hk7s9ykshz0hs9c-upx-5.0.0.drv' failed to build
```
