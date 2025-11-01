From: "griffi-gh" <griffi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dioxus-cli: 0.6.3 -> 0.7.1
Date: Sat, 01 Nov 2025 18:06:07 +0000
Message-ID: <407060.rc2483820381@nixpkgs.nixlore.dev>
In-Reply-To: <407060.patch.d494dc5136a4@nixpkgs.nixlore.dev>
References: <407060@nixpkgs.nixlore.dev> <407060.patch.d494dc5136a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407060#discussion_r2483820381
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dioxus-cli/package.nix b/pkgs/by-name/di/dioxus-cli/package.nix
> @@ -1,77 +1,86 @@
> [...]
>      ];
> -    maintainers = with maintainers; [
> +    maintainers = with lib.maintainers; [
>        xanderio
>        cathalmullan
>      ];
> +    sourceProvenance = with lib.sourceTypes; [
> +      fromSource

pretty sure this is already the default
