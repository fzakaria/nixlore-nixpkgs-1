From: "Zh40Le1ZOOB" <Zh40Le1ZOOB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fishPlugins.fifc: add required runtime dependencies, 0.1.1 -> 0.1.1-unstable-2024-04-07
Date: Sat, 11 May 2024 04:03:01 +0000
Message-ID: <310552.rc1597349470@nixpkgs.nixlore.dev>
In-Reply-To: <310552.rc1596747984@nixpkgs.nixlore.dev>
References: <310552@nixpkgs.nixlore.dev> <310552.rc1596747984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310552#discussion_r1597349470
X-GitHub-Login: Zh40Le1ZOOB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/plugins/fifc.nix b/pkgs/shells/fish/plugins/fifc.nix
> @@ -1,23 +1,37 @@
> [...]
> +  pkgs,
>    buildFishPlugin,
>    fetchFromGitHub,
>  }:
>  buildFishPlugin rec {
>    pname = "fifc";
> -  version = "0.1.1";
> +  version = "unstable-2024-04-07";

Sorry about mistake, solved.
