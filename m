From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quarkdown: init at 1.6.1
Date: Sat, 13 Jun 2026 18:56:08 +0000
Message-ID: <422160.rc3408437003@nixpkgs.nixlore.dev>
In-Reply-To: <422160.patch.c72f684b1d63@nixpkgs.nixlore.dev>
References: <422160@nixpkgs.nixlore.dev> <422160.patch.c72f684b1d63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422160#discussion_r3408437003
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quarkdown/package.nix b/pkgs/by-name/qu/quarkdown/package.nix
> @@ -0,0 +1,126 @@
> [...]
> +
> +  meta = {
> +    description = "Modern Markdown-based typesetting system";
> +    homepage = "https://github.com/iamgio/quarkdown";
> +    license = lib.licenses.gpl3Plus;
> +    maintainers = with lib.maintainers; [ pandapip1 ];
> +    # Build broken on Darwin (seems to try to do networking)
> +    # I'm assuming this means the BSDs are also broken

This has nothing to do with bsd and for gradle packages darwin packages must set ``__darwinAllowLocalNetworking = true;``
