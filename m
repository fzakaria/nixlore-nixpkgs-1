From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pasco: init at 20040505_1
Date: Sun, 18 Feb 2024 11:50:01 +0000
Message-ID: <289580.rc1493748121@nixpkgs.nixlore.dev>
In-Reply-To: <289580.patch.cd3a9fc59a72@nixpkgs.nixlore.dev>
References: <289580@nixpkgs.nixlore.dev> <289580.patch.cd3a9fc59a72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289580#discussion_r1493748121
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pasco/package.nix b/pkgs/by-name/pa/pasco/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Examine the contents of Internet Explorer's cache files for forensic purposes";
> +    mainProgram = "pasco";
> +    homepage = "https://sourceforge.net/projects/fast/files/Pasco/";
> +    maintainers = with maintainers; [ d3vil0p3r ];
> +    platforms = platforms.unix;
> +    license = with licenses; [ free ];

```suggestion
    license = with licenses; [ free ];
```
https://salsa.debian.org/pkg-security-team/pasco/-/blob/debian/master/src/pasco.c?ref_type=heads
think this is a bsd3 -- looks like: https://opensource.org/license/BSD-3-clause/
