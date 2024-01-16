From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scalpel: init at 2.1
Date: Tue, 16 Jan 2024 17:55:24 +0000
Message-ID: <278750.rc1453777307@nixpkgs.nixlore.dev>
In-Reply-To: <278750.rc1453619752@nixpkgs.nixlore.dev>
References: <278750@nixpkgs.nixlore.dev> <278750.rc1453619752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278750#discussion_r1453777307
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scalpel/package.nix b/pkgs/by-name/sc/scalpel/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/sleuthkit/scalpel";
> +    description = "Recover files based on their headers, footers and internal data structures, based on Foremost";
> +    mainProgram = "scalpel";
> +    maintainers = with maintainers; [ shard7 ];
> +    platforms = platforms.unix;
> +    sourceProvenance = with sourceTypes; [ fromSource binaryNativeCode ];

looks like a recent commit https://github.com/NixOS/nixpkgs/pull/279892 might be causing this and there is a PR for the fix: https://github.com/NixOS/nixpkgs/pull/281366
