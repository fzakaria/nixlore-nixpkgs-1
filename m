From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove `nixfmt-classic` from `updateScript`
Date: Wed, 15 Jan 2025 06:36:12 +0000
Message-ID: <373942.rc1916011585@nixpkgs.nixlore.dev>
In-Reply-To: <373942.patch.a2d044c46a9d@nixpkgs.nixlore.dev>
References: <373942@nixpkgs.nixlore.dev> <373942.patch.a2d044c46a9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373942#discussion_r1916011585
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/nano/default.nix b/pkgs/applications/editors/nano/default.nix
> @@ -89,7 +87,6 @@ stdenv.mkDerivation rec {
>          update-source-version ${pname} "$latestTag" --version-key=version --print-changes
>          nixpkgs="$(git rev-parse --show-toplevel)"
>          default_nix="$nixpkgs/pkgs/applications/editors/nano/default.nix"

I think we can drop this `default_nix` variable too.
