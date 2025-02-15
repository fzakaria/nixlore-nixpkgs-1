From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pax-britannica: init at 1.0.0-5
Date: Sat, 15 Feb 2025 18:46:36 +0000
Message-ID: <382358.rc1957173061@nixpkgs.nixlore.dev>
In-Reply-To: <382358.patch.8208e5b36286@nixpkgs.nixlore.dev>
References: <382358@nixpkgs.nixlore.dev> <382358.patch.8208e5b36286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382358#discussion_r1957173061
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pax-britannica/package.nix b/pkgs/by-name/pa/pax-britannica/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +  pname = "pax-britannica";
> +  version = "1.0.0-5";
> +
> +  src = fetchFromGitLab {
> +    domain = "salsa.debian.org";
> +    owner = "games-team";
> +    repo = "pax-britannica";
> +    rev = "00ccbac5";

```suggestion
    tag = "debian/${finalAttrs.version}";
```
