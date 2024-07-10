From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mdk3-master: init at 6-unstable-2015-05-24
Date: Wed, 10 Jul 2024 15:37:21 +0000
Message-ID: <298469.rc1672531284@nixpkgs.nixlore.dev>
In-Reply-To: <298469.patch.f8d95aeede59@nixpkgs.nixlore.dev>
References: <298469@nixpkgs.nixlore.dev> <298469.patch.f8d95aeede59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298469#discussion_r1672531284
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/md/mdk3-master/package.nix b/pkgs/by-name/md/mdk3-master/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  installPhase = ''
> +    make -C osdep install
> +    mkdir -p $out/bin
> +    install -D -m 0755 mdk3 $out/bin/
> +  '';
> +
> +  meta = with lib; {
> +    description = "Modifications to MDK3 to reboot Access Points";

```suggestion
    description = "MDK3 fork able to force reboot Access Points";
```
