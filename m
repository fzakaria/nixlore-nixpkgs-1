From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nicstat: init at 0-unstable-2018-05-09
Date: Wed, 03 Jul 2024 21:39:27 +0000
Message-ID: <324417.rc1664843745@nixpkgs.nixlore.dev>
In-Reply-To: <324417.patch.8c11d8fcc289@nixpkgs.nixlore.dev>
References: <324417@nixpkgs.nixlore.dev> <324417.patch.8c11d8fcc289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324417#discussion_r1664843745
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nicstat/package.nix b/pkgs/by-name/ni/nicstat/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  meta = with lib; {
> +    description = "Network traffic statistics utility for Solaris and Linux";
> +    homepage = "https://github.com/scotte/nicstat";
> +    changelog = "https://github.com/scotte/nicstat/blob/${src.rev}/ChangeLog.txt";
> +    license = licenses.artistic2;
> +    maintainers = with maintainers; [ juliusrickert ];
> +    mainProgram = "nicstat";
> +    platforms = platforms.linux;

```suggestion
    platforms = lib.platforms.unix;
```
