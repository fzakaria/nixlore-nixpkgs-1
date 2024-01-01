From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quick-lint-js: 2.19.0 -> 3.0.0
Date: Mon, 01 Jan 2024 08:58:52 +0000
Message-ID: <278027.rc1438988346@nixpkgs.nixlore.dev>
In-Reply-To: <278027.patch.3799f9d63a8a@nixpkgs.nixlore.dev>
References: <278027@nixpkgs.nixlore.dev> <278027.patch.3799f9d63a8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278027#discussion_r1438988346
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/quick-lint-js/default.nix b/pkgs/development/tools/quick-lint-js/default.nix
> @@ -1,21 +1,19 @@
> [...]
> +  version = "3.0.0";
>  
>    src = fetchFromGitHub {
>      owner = "quick-lint";
>      repo = "quick-lint-js";
>      rev = version;
> -    sha256 = "sha256-5+Cyw1cLgBkTePNNFoNAF2oHnLQDHr4vHiaZHJrewug=";
> +    sha256 = "sha256-7apzP37GK5ZbCxcWfjK1ID6sYa24uoS1GUH3CBDmcRA=";

```suggestion
    hash = "sha256-7apzP37GK5ZbCxcWfjK1ID6sYa24uoS1GUH3CBDmcRA=";
```
