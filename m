From: "deivpaukst" <deivpaukst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] odin: 0-unstable-2024-10-12 -> 0-unstable-2025-01-15
Date: Fri, 31 Jan 2025 13:54:36 +0000
Message-ID: <374101.rc1937358264@nixpkgs.nixlore.dev>
In-Reply-To: <374101.rc1935590089@nixpkgs.nixlore.dev>
References: <374101@nixpkgs.nixlore.dev> <374101.rc1935590089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374101#discussion_r1937358264
X-GitHub-Login: deivpaukst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/od/odin/package.nix b/pkgs/by-name/od/odin/package.nix
> @@ -15,13 +15,13 @@ let
> [...]
> +  version = "0-unstable-2025-01-15";
>  
>    src = fetchFromGitHub {
>      owner = "odin-lang";
>      repo = "Odin";
> -    rev = "af9ae4897ad9e526d74489ddd12cfae179639ff3";
> -    hash = "sha256-ky3jiVk2KfOW4JjXqiCTdnbEu7bnmTVupw2r5fwyB00=";
> +    rev = "2aae4cfd461860bd10dcb922f867c98212a11449";

I'm pretty new to this. 😅 I realized that I just needed to change the revision to the tag. Do you think I should change the name of the pull request to the version tag as well?
