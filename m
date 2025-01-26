From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pycm: 4.0 -> 4.2
Date: Sun, 26 Jan 2025 14:37:55 +0000
Message-ID: <376798.rc1929790543@nixpkgs.nixlore.dev>
In-Reply-To: <376798.patch.27b777df7515@nixpkgs.nixlore.dev>
References: <376798@nixpkgs.nixlore.dev> <376798.patch.27b777df7515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376798#discussion_r1929790543
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycm/default.nix b/pkgs/development/python-modules/pycm/default.nix
> @@ -5,54 +5,55 @@
> [...]
>  
> -  meta = with lib; {
> +  meta = {
>      description = "Multiclass confusion matrix library";
>      homepage = "https://pycm.io";
> -    license = licenses.mit;
> -    maintainers = with maintainers; [ bcdarwin ];
> +    changelog = "https://github.com/sepandhaghighi/pycm/releases/tag/v${version}";

```suggestion
    changelog = "https://github.com/sepandhaghighi/pycm/releases/tag/${src.tag}";
```
