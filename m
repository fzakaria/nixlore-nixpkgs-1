From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.tsme-test: init at 6.6.68-unstable-2022-12-07
Date: Sun, 27 Oct 2024 11:45:47 +0000
Message-ID: <351062.rc1818070515@nixpkgs.nixlore.dev>
In-Reply-To: <351062.r2397508963@nixpkgs.nixlore.dev>
References: <351062@nixpkgs.nixlore.dev> <351062.r2397508963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351062#discussion_r1818070515
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/mem-encryption-tests/default.nix b/pkgs/os-specific/linux/mem-encryption-tests/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  stdenv,
> +  fetchFromGitHub,
> +  kernel,
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "mem-encryption-tests";
> +  version = "0-unstable-2022-12-07";

```suggestion
  version = "${kernel.version}-unstable-2022-12-07";
```
No expert but seems to be common..
