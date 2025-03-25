From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mouseless: init at 0.2.0
Date: Tue, 25 Mar 2025 13:28:05 +0000
Message-ID: <393066.rc2012100927@nixpkgs.nixlore.dev>
In-Reply-To: <393066.patch.961233f91f5e@nixpkgs.nixlore.dev>
References: <393066@nixpkgs.nixlore.dev> <393066.patch.961233f91f5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393066#discussion_r2012100927
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mouseless/package.nix b/pkgs/by-name/mo/mouseless/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  };
> +
> +  meta = with lib; {
> +    description = "A replacement for the mouse in Linux";
> +    longDescription = ''
> +      This program allows you to control the mouse pointer in Linux
> +      with the keyboard. It works in all Linux distributions, even those
> +      running with Wayland.'';

```suggestion
    longDescription = ''
      This program allows you to control the mouse pointer in Linux
      with the keyboard. It works in all Linux distributions, even those
      running with Wayland.
    '';
```
