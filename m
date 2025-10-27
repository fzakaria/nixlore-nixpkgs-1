From: "fkz" <fkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodePackages.rush: fails to launch
Date: Mon, 27 Oct 2025 11:52:43 +0000
Message-ID: <389427.c3450893306@nixpkgs.nixlore.dev>
In-Reply-To: <389427@nixpkgs.nixlore.dev>
References: <389427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389427#issuecomment-3450893306
X-GitHub-Login: fkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, it fails to find `@pnpm/dependency-path-lockfile-pre-v9`  which is defined as

``` 
"@pnpm/dependency-path-lockfile-pre-v9": "npm:@pnpm/dependency-path@~2.1.2"
``` 

in the `package.json` file. Maybe the nodePackages infrastructure doesn't support the renaming of packages via `npm:`?
