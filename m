From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keen4: modernize & adopt
Date: Sun, 16 Mar 2025 17:52:51 +0000
Message-ID: <390436.rc1997671800@nixpkgs.nixlore.dev>
In-Reply-To: <390436.patch.117b2045e85d@nixpkgs.nixlore.dev>
References: <390436@nixpkgs.nixlore.dev> <390436.patch.117b2045e85d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390436#discussion_r1997671800
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keen4/package.nix b/pkgs/by-name/ke/keen4/package.nix
> @@ -1,56 +1,42 @@
> [...]
> -    chmod +x $out/bin/keen4
> +    dosbox ./KEEN4E.EXE -fullscreen -exit
>    '';
> 
>    meta = {
>      description = "Commander Keen Episode 4: Secret of the Oracle";
> +    homepage = "https://archive.org/details/msdos_Commander_Keen_4_-_Secret_of_the_Oracle_1991";
>      license = lib.licenses.unfree;

```suggestion
    license = lib.licenses.unfreeRedistributable;
```
