From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.cord-nvim: 2024-07-19 -> unstable-2024-09-26
Date: Thu, 03 Oct 2024 12:15:29 +0000
Message-ID: <344478.rc1786118486@nixpkgs.nixlore.dev>
In-Reply-To: <344478.patch.8b432ef8ddfe@nixpkgs.nixlore.dev>
References: <344478@nixpkgs.nixlore.dev> <344478.patch.8b432ef8ddfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344478#discussion_r1786118486
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -590,19 +590,19 @@ in
>  
>    cord-nvim =
>      let
> -      version = "2024-07-19";
> +      version = "unstable-2024-09-26";

```suggestion
      version = "0-unstable-2024-09-26";
```
This is the new convention for the unstable versions.
