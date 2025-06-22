From: "TBS1996" <TBS1996@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] speki: init at 0.1.0
Date: Sun, 22 Jun 2025 06:27:33 +0000
Message-ID: <417442.rc2160236342@nixpkgs.nixlore.dev>
In-Reply-To: <417442.rc2160073601@nixpkgs.nixlore.dev>
References: <417442@nixpkgs.nixlore.dev> <417442.rc2160073601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417442#discussion_r2160236342
X-GitHub-Login: TBS1996
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/speki/package.nix b/pkgs/by-name/sp/speki/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +}:
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "speki";
> +  version = "0.1.0-unstable-2025-06-17";
> +
> +  src = fetchFromGitHub {
> +    owner = "tbs1996";
> +    repo = "spekispace";

yes, the speki repository is a previous implementation of this program which is a terminal based program, I'm no longer maintaining it.

for the past year I've worked on creating a gui version of speki, which is what im committing here. I know there's no adoptoin for this program yet, but I'm very dedicated to it, you can glance over the git log if you'd like to see. The reason I'm trying to get it into nixpkgs is because i feel it's ready to be shared and I want to make it easier to install it.
