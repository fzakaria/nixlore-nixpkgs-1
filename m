From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-chain: init at 0-unstable-2024-08-09
Date: Thu, 19 Sep 2024 11:45:36 +0000
Message-ID: <342850.rc1766686668@nixpkgs.nixlore.dev>
In-Reply-To: <342850.patch.d7bc62a1c4e8@nixpkgs.nixlore.dev>
References: <342850@nixpkgs.nixlore.dev> <342850.patch.d7bc62a1c4e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342850#discussion_r1766686668
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-chain/package.nix b/pkgs/by-name/gi/git-chain/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "git-chain";
> +  version = "0-unstable-2024-09-09";
> +
> +  src = fetchFromGitHub {
> +    owner = "dashed";
> +    repo = pname;

```suggestion
    repo = "git-chain";
```
