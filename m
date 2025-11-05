From: "RatCornu" <RatCornu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] suwayomi-server: refactor; suwayomi-webui: init at 20251230.01
Date: Wed, 05 Nov 2025 13:16:13 +0000
Message-ID: <404187.rc2494438672@nixpkgs.nixlore.dev>
In-Reply-To: <404187.patch.651995563844@nixpkgs.nixlore.dev>
References: <404187@nixpkgs.nixlore.dev> <404187.patch.651995563844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404187#discussion_r2494438672
X-GitHub-Login: RatCornu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/suwayomi-server/package.nix b/pkgs/by-name/su/suwayomi-server/package.nix
> @@ -1,59 +1,166 @@
> [...]
> +    inherit (jdk.meta) platforms;
> +    sourceProvenance = with lib.sourceTypes; [
> +      fromSource
> +      binaryBytecode
> +    ];
> +    maintainers = with lib.maintainers; [
> +      ratcornu
> +      nanoyaki

You can order the maintainers in alphabetcal order: I don't think it is a good idea to order by "importance" or date.
