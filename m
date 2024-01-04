From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bytecode-viewer: init at 2.12
Date: Thu, 04 Jan 2024 22:54:02 +0000
Message-ID: <278498.rc1442332444@nixpkgs.nixlore.dev>
In-Reply-To: <278498.rc1442296716@nixpkgs.nixlore.dev>
References: <278498@nixpkgs.nixlore.dev> <278498.rc1442296716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278498#discussion_r1442332444
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/by/bytecode-viewer/package.nix b/pkgs/by-name/by/bytecode-viewer/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +    mainProgram = "bytecode-viewer";
> +    maintainers = with maintainers; [ shard7 d3vil0p3r ];
> +    platforms = platforms.unix;
> +    sourceProvenance = with sourceTypes; [
> +      fromSource
> +      binaryBytecode  # deps
> +    ];
> +    license = with licenses; gpl3Only;

Fixed. Thanks
