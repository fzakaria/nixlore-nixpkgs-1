From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vfox: init at 0.6.10
Date: Thu, 29 May 2025 06:19:35 +0000
Message-ID: <411917.c2918426700@nixpkgs.nixlore.dev>
In-Reply-To: <411917@nixpkgs.nixlore.dev>
References: <411917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411917#issuecomment-2918426700
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM
```console
[nix-shell:~/.cache/nixpkgs-review/pr-411917]$ ./results/vfox-x86_64-linux/bin/vfox add nodejs
Fetching nodejs manifest...
Downloading vfox-nodejs-0.3.0.zip...
Validating /home/alice/.version-fox/plugin/vfox-nodejs-0.3.0.zip ...
Plugin info:
Name     -> nodejs
Version  -> 0.3.0
Homepage -> https://github.com/version-fox/vfox-nodejs
Desc     -> Node.js runtime environment.
Add nodejs plugin successfully!
Please use `vfox install nodejs@<version>` to install the version you need.

[nix-shell:~/.cache/nixpkgs-review/pr-411917]$ ./results/vfox-x86_64-linux/bin/vfox i nodejs@latest
Preinstalling nodejs@24.1.0...
Downloading... 100% [======================================================================================================================================================================================================================================================================================================================================================] (33 MB/s)
Verifying checksum 4d2beaa55d962c1b31d6a4663cc831087f79f83f304a066963b65c8f4495843f...
Unpacking /home/alice/.version-fox/cache/nodejs/node-v24.1.0-linux-x64.tar.gz...
Install nodejs@24.1.0 success!
Please use vfox use nodejs@24.1.0 to use it.

```
