From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] criterion: 2.4.1 -> 2.4.2, add maintainer, migrate by-name, add version check
Date: Sat, 04 May 2024 16:22:23 +0000
Message-ID: <308951.rc1590013299@nixpkgs.nixlore.dev>
In-Reply-To: <308951.patch.6fc65a60ee02@nixpkgs.nixlore.dev>
References: <308951@nixpkgs.nixlore.dev> <308951.patch.6fc65a60ee02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308951#discussion_r1590013299
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/criterion/package.nix b/pkgs/by-name/cr/criterion/package.nix
> @@ -0,0 +1,137 @@
> [...]
> +  version = "2.4.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "Snaipe";
> +    repo = "Criterion";
> +    rev = "v${version}";
> +    sha256 = "sha256-5GH7AYjrnBnqiSmp28BoaM1Xmy8sPs1atfqJkGy3Yf0=";
> +    fetchSubmodules = true;

```suggestion
    fetchSubmodules = true;
    hash = "sha256-5GH7AYjrnBnqiSmp28BoaM1Xmy8sPs1atfqJkGy3Yf0=";
```
