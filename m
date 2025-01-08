From: "nartsisss" <nartsisss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_cargo-hakari:_0.9.33_=E2=86=92_0.9.35?=
Date: Wed, 08 Jan 2025 19:00:32 +0000
Message-ID: <371399.rc1907667490@nixpkgs.nixlore.dev>
In-Reply-To: <371399.patch.3833a4ca0988@nixpkgs.nixlore.dev>
References: <371399@nixpkgs.nixlore.dev> <371399.patch.3833a4ca0988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371399#discussion_r1907667490
X-GitHub-Login: nartsisss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-hakari/package.nix b/pkgs/by-name/ca/cargo-hakari/package.nix
> @@ -6,16 +6,16 @@
> [...]
> +  version = "0.9.35";
>  
>    src = fetchFromGitHub {
>      owner = "guppy-rs";
>      repo = "guppy";
>      rev = "cargo-hakari-${version}";
> -    sha256 = "sha256-oJZiGXsOl00Bim/olYYSqt/p3j6dTw25IURcwdXYrAo=";
> +    sha256 = "sha256-+IjtK4kSm2vThgIxDsBLpoh0j9cDhhEqI6Hr2BmC7hc=";

```suggestion
    hash = "sha256-+IjtK4kSm2vThgIxDsBLpoh0j9cDhhEqI6Hr2BmC7hc=";
```
