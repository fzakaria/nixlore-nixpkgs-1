From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cyclonedds-cxx: init at v0.10.4
Date: Wed, 03 Apr 2024 12:01:10 +0000
Message-ID: <263036.rc1549593080@nixpkgs.nixlore.dev>
In-Reply-To: <263036.patch.edbe783b175b@nixpkgs.nixlore.dev>
References: <263036@nixpkgs.nixlore.dev> <263036.patch.edbe783b175b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263036#discussion_r1549593080
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cy/cyclonedds-cxx/package.nix b/pkgs/by-name/cy/cyclonedds-cxx/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  pname = "cyclonedds-cxx";
> +  version = "0.10.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "eclipse-cyclonedds";
> +    repo = "cyclonedds-cxx";
> +    rev = version;
> +    sha256 = "sha256-/Bb4lhDeJFCZpsf+EfKSJpX5Xv5mFms5miw36be1goQ=";

```suggestion
    hash = "sha256-/Bb4lhDeJFCZpsf+EfKSJpX5Xv5mFms5miw36be1goQ=";
```
