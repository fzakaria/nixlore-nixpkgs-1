From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mangohud: 0.7.2 -> 0.8.0
Date: Wed, 12 Feb 2025 16:22:09 +0000
Message-ID: <381317.rc1953001615@nixpkgs.nixlore.dev>
In-Reply-To: <381317.patch.b25b77a07c54@nixpkgs.nixlore.dev>
References: <381317@nixpkgs.nixlore.dev> <381317.patch.b25b77a07c54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381317#discussion_r1953001615
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/mangohud/default.nix b/pkgs/tools/graphics/mangohud/default.nix
> @@ -47,28 +48,13 @@ let
> [...]
>    # Derived from subprojects/imgui.wrap
>    imgui = rec {
>      version = "1.89.9";
>      src = fetchFromGitHub {
>        owner = "ocornut";
>        repo = "imgui";
> -      rev = "refs/tags/v${version}";
> +      tag = "v${version}";

Not so big fan that changes like this flowed into the formatting commit.
