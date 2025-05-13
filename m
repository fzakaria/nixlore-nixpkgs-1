From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ty: init at 0.0.1-alpha.1
Date: Tue, 13 May 2025 23:43:33 +0000
Message-ID: <406881.rc2087776669@nixpkgs.nixlore.dev>
In-Reply-To: <406881.patch.191a76089168@nixpkgs.nixlore.dev>
References: <406881@nixpkgs.nixlore.dev> <406881.patch.191a76089168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406881#discussion_r2087776669
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/ty/package.nix b/pkgs/by-name/ty/ty/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "astral-sh";
> +    repo = "ruff";
> +    rev = "f8890b70c35b2d05a8fa21958077de2aab5ba2ad";
> +    hash = "sha256-5kkUYa7fwGf+X11W//XXsEAna8fiNcl3bhALOiXjnHQ=";
> +  };
> +
> +  useFetchCargoVendor = true;

This is the default now:
```suggestion
```
