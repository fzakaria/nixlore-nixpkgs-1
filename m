From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.locust: init at 2.31.2
Date: Wed, 20 Nov 2024 17:28:04 +0000
Message-ID: <334644.c2489175077@nixpkgs.nixlore.dev>
In-Reply-To: <334644@nixpkgs.nixlore.dev>
References: <334644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334644#issuecomment-2489175077
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin fails
```
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Executing yarnConfigHook
       > yarn config v1.22.22
       > warning Skipping preferred cache folder "/tmp/home/Library/Caches/Yarn" because it is not writable.
       > warning Selected the next writable cache folder in the list, will be "/private/tmp/nix-build-locust-ui-2.31.2.drv-0/.yarn-cache-351".
       > error Error: EACCES: permission denied, open '/tmp/home/.yarnrc'
       > info Visit https://yarnpkg.com/en/docs/cli/config for documentation about this command.
```
