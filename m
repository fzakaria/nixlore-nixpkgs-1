From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tomlq: init at 0.1.6
Date: Mon, 09 Sep 2024 09:39:08 +0000
Message-ID: <340634.rc1749933927@nixpkgs.nixlore.dev>
In-Reply-To: <340634.patch.253d76b8f418@nixpkgs.nixlore.dev>
References: <340634@nixpkgs.nixlore.dev> <340634.patch.253d76b8f418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340634#discussion_r1749933927
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tomlq/package.nix b/pkgs/by-name/to/tomlq/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "tomlq";
> +  version = "0.1.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "cryptaliagy";
> +    repo = "tomlq";
> +    rev = version;

```suggestion
    rev = "refs/tags/${version}";
```
