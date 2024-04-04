From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] centerpiece: init at 1.0.0
Date: Thu, 04 Apr 2024 10:34:44 +0000
Message-ID: <301329.rc1551422334@nixpkgs.nixlore.dev>
In-Reply-To: <301329.patch.bebb99589cb6@nixpkgs.nixlore.dev>
References: <301329@nixpkgs.nixlore.dev> <301329.patch.bebb99589cb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301329#discussion_r1551422334
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/centerpiece/package.nix b/pkgs/by-name/ce/centerpiece/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "centerpiece";
> +  version = "1.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "friedow";
> +    repo = pname;

```suggestion
    repo = "centerpiece";
```
