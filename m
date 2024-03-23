From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtkhash: init at 1.5
Date: Sat, 23 Mar 2024 03:57:14 +0000
Message-ID: <298192.rc1536554968@nixpkgs.nixlore.dev>
In-Reply-To: <298192.patch.6929a7444d4f@nixpkgs.nixlore.dev>
References: <298192@nixpkgs.nixlore.dev> <298192.patch.6929a7444d4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298192#discussion_r1536554968
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gt/gtkhash/package.nix b/pkgs/by-name/gt/gtkhash/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "A cross-platform desktop utility for computing message digests or checksums";
> +    homepage = "https://github.com/gtkhash/gtkhash";
> +    license = with licenses; [ gpl2Plus ];
> +    maintainers = with maintainers; [ ByteSudoer ];
> +    mainProgram = "gtkhash";
> +  };

```suggestion
    platforms = platforms.unix;
  };
```
