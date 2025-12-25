From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audiveris: init at 5.5.3
Date: Thu, 25 Dec 2025 16:23:46 +0000
Message-ID: <361701.rc2647149614@nixpkgs.nixlore.dev>
In-Reply-To: <361701.patch.f4ec001723a2@nixpkgs.nixlore.dev>
References: <361701@nixpkgs.nixlore.dev> <361701.patch.f4ec001723a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361701#discussion_r2647149614
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/audiveris/package.nix b/pkgs/by-name/au/audiveris/package.nix
> @@ -0,0 +1,136 @@
> [...]
> +    description = "Open-source Optical Music Recognition";
> +    sourceProvenance = with lib.sourceTypes; [
> +      fromSource
> +      binaryBytecode # mitm cache
> +    ];
> +    mainProgram = "audiveris";
> +    license = lib.licenses.agpl3Plus;
> +    maintainers = with lib.maintainers; [ twz123 ];

I'd like to adopt this as well

```suggestion
    maintainers = with lib.maintainers; [ eclairevoyant twz123 ];
```
