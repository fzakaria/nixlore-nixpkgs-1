From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsh-zhooks: init at 0-unstable-10-31-2021
Date: Sun, 17 Mar 2024 22:31:45 +0000
Message-ID: <296562.rc1527629359@nixpkgs.nixlore.dev>
In-Reply-To: <296562@nixpkgs.nixlore.dev>
References: <296562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296562#discussion_r1527629359
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zhooks/default.nix b/pkgs/shells/zsh/zhooks/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +stdenv.mkDerivation {
> +  inherit pname;
> +  version = "e6616b4a2786b45a56a2f591b79439836e678d22";
> +  src = fetchgit {
> +    url = "https://github.com/agkozak/zhooks";
> +    hash = "sha256-zahXMPeJ8kb/UZd85RBcMbomB7HjfEKzQKjF2NnumhQ=";
> +  };
> +  strictDeps = true;

There is no point in strictDeps as there aren't any other deps here
