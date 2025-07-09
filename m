From: "spikespaz" <spikespaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] materia-kde-theme: update to 20220823-unstable-2023-07-15
Date: Wed, 09 Jul 2025 10:29:19 +0000
Message-ID: <423691.rc2194663495@nixpkgs.nixlore.dev>
In-Reply-To: <423691.rc2193988830@nixpkgs.nixlore.dev>
References: <423691@nixpkgs.nixlore.dev> <423691.rc2193988830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423691#discussion_r2194663495
X-GitHub-Login: spikespaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/materia-kde-theme/package.nix b/pkgs/by-name/ma/materia-kde-theme/package.nix
> @@ -6,13 +6,13 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "materia-kde-theme";
> -  version = "20220714";
> +  version = "20220823+unstable-2023-07-15";

Interesting, you're absolutely right. While I disagree with the guideline, as a hyphen does not sufficiently adjoin two informations of similar kind, but instead is a delineation, I will concede. The section you linked provides instructions exactly for this case.

> If a package is a commit from a repository without a version assigned, then the version attribute *should* be the latest upstream version preceding that commit, followed by `-unstable-` and the date of the (fetched) commit. The date *must* be in "YYYY-MM-DD" format.

I will note that this deviation isn't a blocker because of the imperative language used: *"should"*.
