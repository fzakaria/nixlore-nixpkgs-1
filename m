From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goldboot: init at 0.0.10
Date: Fri, 28 Mar 2025 00:42:46 +0000
Message-ID: <387127.rc2017761360@nixpkgs.nixlore.dev>
In-Reply-To: <387127.patch.d28aef0ba96b@nixpkgs.nixlore.dev>
References: <387127@nixpkgs.nixlore.dev> <387127.patch.d28aef0ba96b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387127#discussion_r2017761360
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goldboot/package.nix b/pkgs/by-name/go/goldboot/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "goldboot";
> +  version = "0.0.10";
> +
> +  src = fetchFromGitHub {
> +    owner = "fossable";
> +    repo = "goldboot";
> +    rev = "goldboot-v${version}";

```suggestion
    rev = "goldboot-v${finalAttrs.version}";
```
