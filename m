From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.tsme-test: init at 6.6.68-unstable-2022-12-07
Date: Sat, 26 Oct 2024 17:12:07 +0000
Message-ID: <351062.rc1817892118@nixpkgs.nixlore.dev>
In-Reply-To: <351062.r2397306795@nixpkgs.nixlore.dev>
References: <351062@nixpkgs.nixlore.dev> <351062.r2397306795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351062#discussion_r1817892118
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/mem-encryption-tests/default.nix b/pkgs/os-specific/linux/mem-encryption-tests/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  pname = "mem-encryption-tests";
> +  version = "0-master-2022-12-07";
> +
> +  src = fetchFromGitHub {
> +    owner = "AMDESE";
> +    repo = "mem-encryption-tests";
> +    rev = "7abb072ffc50ceb0b4145ae84105ce6c91bd1ff4";
> +    sha256 = "sha256:1i4x1ar05yjaw03997l530f87xfj1b2qhh2kiw42swisb8d80hmz";

```suggestion
    hash = "";
```

`hash` should be used instead of the older `sha256`

And for the formatting just use `nixfmt` :)
