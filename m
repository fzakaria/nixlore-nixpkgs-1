From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] win-max-2-fan-control: init at 1.0.0
Date: Fri, 04 Jul 2025 01:54:56 +0000
Message-ID: <366704.rc2184125664@nixpkgs.nixlore.dev>
In-Reply-To: <366704.patch.5f3e996f66d0@nixpkgs.nixlore.dev>
References: <366704@nixpkgs.nixlore.dev> <366704.patch.5f3e996f66d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366704#discussion_r2184125664
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/win-max-2-fan-control/default.nix b/pkgs/tools/misc/win-max-2-fan-control/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  meta = with lib; {
> +    description = "Fan control for GPD Win Max 2 under Linux ";
> +    homepage = "https://github.com/matega/win-max-2-fan-control";
> +    license = licenses.gpl3;
> +    mainProgram = "winmax2fancontrol";
> +    maintainers = with maintainers; [ voronind ];
> +    platforms = platforms.linux;
> +  };

```suggestion
  meta = {
    description = "Fan control for GPD Win Max 2 under Linux ";
    homepage = "https://github.com/matega/win-max-2-fan-control";
    license = lib.licenses.gpl3;
    mainProgram = "winmax2fancontrol";
    maintainers = with lib.maintainers; [ voronind ];
    platforms = lib.platforms.linux;
  };
```
