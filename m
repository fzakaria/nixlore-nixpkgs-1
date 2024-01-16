From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scalpel: init at 2.1
Date: Tue, 16 Jan 2024 10:10:36 +0000
Message-ID: <278750.rc1453206886@nixpkgs.nixlore.dev>
In-Reply-To: <278750.rc1442216098@nixpkgs.nixlore.dev>
References: <278750@nixpkgs.nixlore.dev> <278750.rc1442216098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278750#discussion_r1453206886
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scalpel/package.nix b/pkgs/by-name/sc/scalpel/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/sleuthkit/scalpel";
> +    description = "Recover files based on their headers, footers and internal data structures, based on Foremost";
> +    mainProgram = "scalpel";
> +    maintainers = with maintainers; [ shard7 ];
> +    platforms = platforms.unix;
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode binaryBytecode ];

I think `sourceProvenance` can be removed -- can you point me to where the binary is that is distributed? i did a quick look and didn't find one, unless it is embedded in the code or the archive...
