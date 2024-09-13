From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpt4all-bindings: init at version 3.2.1
Date: Fri, 13 Sep 2024 05:47:12 +0000
Message-ID: <340717.rc1758217396@nixpkgs.nixlore.dev>
In-Reply-To: <340717.patch.5d6bbe995115@nixpkgs.nixlore.dev>
References: <340717@nixpkgs.nixlore.dev> <340717.patch.5d6bbe995115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340717#discussion_r1758217396
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5294,6 +5294,8 @@ self: super: with self; {
>  
>    gpt-2-simple = callPackage ../development/python-modules/gpt-2-simple { };
>  
> +  gpt4all-bindings = callPackage ../development/python-modules/gpt4all-bindings { };

```suggestion
  gpt4all = callPackage ../development/python-modules/gpt4all { };
```
