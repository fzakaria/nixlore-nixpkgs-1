From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yew-fmt: init at 0.5.3
Date: Tue, 11 Feb 2025 02:07:52 +0000
Message-ID: <380912.rc1950141924@nixpkgs.nixlore.dev>
In-Reply-To: <380912.rc1950137954@nixpkgs.nixlore.dev>
References: <380912@nixpkgs.nixlore.dev> <380912.rc1950137954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380912#discussion_r1950141924
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ye/yew-fmt/package.nix b/pkgs/by-name/ye/yew-fmt/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "yew-fmt";
> +  version = "0.5.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "its-the-shrimp";
> +    repo = "yew-fmt";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
