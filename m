From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sss_code: init at 0.2.0
Date: Tue, 09 Apr 2024 04:39:16 +0000
Message-ID: <302495.rc1556877762@nixpkgs.nixlore.dev>
In-Reply-To: <302495@nixpkgs.nixlore.dev>
References: <302495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302495#discussion_r1556877762
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ss/sss/package.nix b/pkgs/by-name/ss/sss/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "sss";
> +  version = "0.1.8";
> +
> +  src = fetchFromGitHub {
> +    owner = "SergioRibera";
> +    repo = "sss";
> +    rev = "sss_code/v{version}";

```suggestion
    rev = "sss_code/v${version}";
```
