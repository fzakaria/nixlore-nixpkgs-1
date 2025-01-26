From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] speakeasy-cli: init at 1.5.0
Date: Sun, 26 Jan 2025 15:04:59 +0000
Message-ID: <370293.rc1929795865@nixpkgs.nixlore.dev>
In-Reply-To: <370293.patch.6aba218862a6@nixpkgs.nixlore.dev>
References: <370293@nixpkgs.nixlore.dev> <370293.patch.6aba218862a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370293#discussion_r1929795865
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8236,6 +8236,8 @@ with pkgs;
>  
>    moon = callPackage ../development/tools/build-managers/moon/default.nix { };
>  
> +  speakeasy-cli = callPackage ../by-name/sp/speakeasy-cli { };

```suggestion
```
Done automatically
