From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zen-browser: init at 1.23.4b
Date: Tue, 10 Mar 2026 21:35:27 +0000
Message-ID: <363992.rc2914612327@nixpkgs.nixlore.dev>
In-Reply-To: <363992.rc2914484772@nixpkgs.nixlore.dev>
References: <363992@nixpkgs.nixlore.dev> <363992.rc2914484772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363992#discussion_r2914612327
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zen-browser/package.nix b/pkgs/by-name/ze/zen-browser/package.nix
> @@ -0,0 +1,160 @@
> [...]
> +    hash = "sha256-7JPlBAojt9vp7HfrSnzNqYIIVteFG/L2F/NnO2NUy28";
> +  };
> +
> +  patchedSurfer = buildNpmPackage {
> +    pname = "surfer-patched";
> +    version = "0-unstable-2026-01-25";
> +
> +    src = fetchFromGitHub {

No, I have to change this. I just haven't had time. Also thank you for the reviews they are tiny nitpicks, I would like to remind of this guideline in the readme: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#a-reviewer-requested-a-bunch-of-insubstantial-changes to avoid getting into trouble. I will get around to responding to your nitpicks on the weekend, as I have school.

UPDATE: I have responded to all of those nitpicks sept for the update script since I had spear time from school, I will do the update script this weekend since I have co-curricular activity's (school and non-school) and school.
