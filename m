From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dopewars: init at 1.6.2
Date: Sat, 03 Feb 2024 13:46:54 +0000
Message-ID: <281805.rc1477067749@nixpkgs.nixlore.dev>
In-Reply-To: <281805.patch.cd1d4f62bc53@nixpkgs.nixlore.dev>
References: <281805@nixpkgs.nixlore.dev> <281805.patch.cd1d4f62bc53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281805#discussion_r1477067749
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dopewars/package.nix b/pkgs/by-name/do/dopewars/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +      --add-flags '-f ${scoreDirectory}/dopewars.sco'
> +  '';
> +
> +  meta = with lib; {
> +    description = "Game simulating the life of a drug dealer in New York";
> +    license = licenses.gpl2;
> +    maintainers = with maintainers; [ geri1701 ];
> +    platforms = platforms.linux;

maybe

```suggestion
    platforms = platforms.unix;
```
