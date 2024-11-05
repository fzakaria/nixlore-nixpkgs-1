From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: automatically enable services.displayManager
Date: Tue, 05 Nov 2024 15:19:17 +0000
Message-ID: <353848.rc1829543404@nixpkgs.nixlore.dev>
In-Reply-To: <353848.patch.0a785f6f426b@nixpkgs.nixlore.dev>
References: <353848@nixpkgs.nixlore.dev> <353848.patch.0a785f6f426b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353848#discussion_r1829543404
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/gdm.nix b/nixos/modules/services/x11/display-managers/gdm.nix
> @@ -147,6 +147,9 @@ in
>  
>      services.displayManager =
>        {
> +        # Enable desktop session data
> +        enable = lib.mkDefault true;

```suggestion
        enable = true;
```
otherwise things don't work as you already seen
