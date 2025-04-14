From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goldboot: init at 0.0.10
Date: Mon, 14 Apr 2025 01:55:06 +0000
Message-ID: <387127.rc2041296741@nixpkgs.nixlore.dev>
In-Reply-To: <387127.patch.d28aef0ba96b@nixpkgs.nixlore.dev>
References: <387127@nixpkgs.nixlore.dev> <387127.patch.d28aef0ba96b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387127#discussion_r2041296741
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goldboot/package.nix b/pkgs/by-name/go/goldboot/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  meta = {
> +    mainProgram = "goldboot";
> +    description = "Immutable infrastructure for the desktop";
> +    homepage = "https://github.com/fossable/goldboot";
> +    changelog = "https://github.com/fossable/goldboot/releases/tag/goldboot-v${finalAttrs.version}";
> +    license = lib.licenses.agpl3Plus;
> +    sourceProvenance = with lib.sourceTypes; [ fromSource ];

from source is the default
```suggestion
```
