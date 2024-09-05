From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oscavmgr: init at 0.4.1
Date: Thu, 05 Sep 2024 02:56:05 +0000
Message-ID: <339627.rc1744736542@nixpkgs.nixlore.dev>
In-Reply-To: <339627.patch.15b6601c33ed@nixpkgs.nixlore.dev>
References: <339627@nixpkgs.nixlore.dev> <339627.patch.15b6601c33ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339627#discussion_r1744736542
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/oscavmgr/package.nix b/pkgs/by-name/os/oscavmgr/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "oscavmgr";
> +  version = "0.4.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "galister";
> +    repo = "oscavmgr";
> +    rev = "v${version}";

```suggestion
    rev = "refs/tags/v${version}";
```
