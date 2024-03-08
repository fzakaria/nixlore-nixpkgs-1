From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sn-pro: init at 1.1.0
Date: Fri, 08 Mar 2024 20:51:53 +0000
Message-ID: <290744.rc1518279359@nixpkgs.nixlore.dev>
In-Reply-To: <290744.patch.2bc8d8f5e662@nixpkgs.nixlore.dev>
References: <290744@nixpkgs.nixlore.dev> <290744.patch.2bc8d8f5e662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290744#discussion_r1518279359
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/sn-pro/package.nix b/pkgs/by-name/sn/sn-pro/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +stdenvNoCC.mkDerivation rec {
> +  pname = "sn-pro";
> +  version = "1.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "supernotes";
> +    repo = pname;
> +    rev = "${version}";

```suggestion
    rev = version;
```

unnecessary string interpolation.
