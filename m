From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulnix: 1.10.2 -> 1.11.0
Date: Thu, 27 Mar 2025 19:15:25 +0000
Message-ID: <391784.rc2017471141@nixpkgs.nixlore.dev>
In-Reply-To: <391784.patch.7115a2b73d4e@nixpkgs.nixlore.dev>
References: <391784@nixpkgs.nixlore.dev> <391784.patch.7115a2b73d4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391784#discussion_r2017471141
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vu/vulnix/package.nix b/pkgs/by-name/vu/vulnix/package.nix
> @@ -6,22 +6,17 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "nix-community";
>      repo = "vulnix";
> -    rev = "9abfc80da0b4135e982332e448a3969f3b28785b";
> -    hash = "sha256-gSgAGN7LlciW4uY3VS49CbZ9WuRUcduJ5V7JesA8OVo=";
> +    tag = version;
> +    hash = "sha256-bQjmAmTRP/ce25hSP1nTtuDmUtk46DxkKWtylJRoj3s=";
>    };

```suggestion
__darwinAllowLocalNetworking = true;
```
