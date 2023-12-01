From: "Nexushunter" <Nexushunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-edit: unstable-2023-11-02 -> unstable-2023-11-29
Date: Fri, 01 Dec 2023 15:20:16 +0000
Message-ID: <271454.rc1412239482@nixpkgs.nixlore.dev>
In-Reply-To: <271454.patch.acb5cc73030f@nixpkgs.nixlore.dev>
References: <271454@nixpkgs.nixlore.dev> <271454.patch.acb5cc73030f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271454#discussion_r1412239482
X-GitHub-Login: Nexushunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-edit/package.nix b/pkgs/by-name/co/cosmic-edit/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "cosmic-edit";
> +  version = "unstable-2023-11-29";
> +
> +  src = fetchFromGitHub {
> +    owner = "pop-os";
> +    repo = "pname";

Noob question: should this be a string or the accessor to `pname`?

ie. repo = pname; or repo = "$pname"; or similar.
