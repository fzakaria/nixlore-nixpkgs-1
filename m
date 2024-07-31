From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nexusmods-app: refactor the unfree variant
Date: Wed, 31 Jul 2024 19:53:09 +0000
Message-ID: <331355.rc1699030685@nixpkgs.nixlore.dev>
In-Reply-To: <331355.rc1699007721@nixpkgs.nixlore.dev>
References: <331355@nixpkgs.nixlore.dev> <331355.rc1699007721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331355#discussion_r1699030685
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
> @@ -108,7 +112,6 @@ buildDotnetModule rec {
>    };

Seems most other packages just set `nativeBuildInputs = [ nexusmods-app ]` in the test derivations.

Maybe the `-unfree` override in all-packages.nix should also be overriding the `nexusmods-app` argument passed in?
