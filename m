From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bytecode-viewer: init at 2.12
Date: Thu, 04 Jan 2024 22:07:04 +0000
Message-ID: <278498.rc1442296716@nixpkgs.nixlore.dev>
In-Reply-To: <278498.patch.c1a4483d012d@nixpkgs.nixlore.dev>
References: <278498@nixpkgs.nixlore.dev> <278498.patch.c1a4483d012d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278498#discussion_r1442296716
X-GitHub-Login: AndersonTorres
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

```suggestion
    license = with licenses; [ gpl3Only ];
```

Well, if you will use with, why not a list?
