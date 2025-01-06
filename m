From: "FKouhai" <FKouhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: statping-ng
Date: Mon, 06 Jan 2025 22:28:47 +0000
Message-ID: <364364.c2574037428@nixpkgs.nixlore.dev>
In-Reply-To: <364364@nixpkgs.nixlore.dev>
References: <364364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364364#issuecomment-2574037428
X-GitHub-Login: FKouhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

another quick update, today I think I made a lot of progress on this, right now Im having issues on the yarn run build command, since there seems to be an issue with cross-env not being on PATH after running the yarn install commands
```(bash)
       > $ rm -rf dist && cross-env NODE_ENV=production webpack --mode production
       > /bin/sh: cross-env: not found
       > error Command failed with exit code 127.
       > info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.
       For full logs, run 'nix log /nix/store/iad7llv346ai1xjbqpcn5cmys2f47p7q-statping-ng-v0.91.0.drv'.
```
Once I figure that out I can prepare a proper PR
