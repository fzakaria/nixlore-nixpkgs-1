From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] microsocks: init at 1.0.4
Date: Mon, 18 Mar 2024 14:21:00 +0000
Message-ID: <296852.rc1528659362@nixpkgs.nixlore.dev>
In-Reply-To: <296852.patch.4d16584c4140@nixpkgs.nixlore.dev>
References: <296852@nixpkgs.nixlore.dev> <296852.patch.4d16584c4140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296852#discussion_r1528659362
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/microsocks/package.nix b/pkgs/by-name/mi/microsocks/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  installPhase = ''
> +    install -Dm 755 microsocks -t $out/bin/
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/rofl0r/microsocks";
> +    description = "tiny, portable SOCKS5 server with very moderate resource usage ";

See: [https://github.com/NixOS/nixpkgs/blob/3551c607f454ee855e54db5686464c8dcf83ceae/doc/stdenv/meta.chapter.md#description-var-meta-description](https://github.com/NixOS/nixpkgs/blob/3551c607f454ee855e54db5686464c8dcf83ceae/doc/stdenv/meta.chapter.md#description-var-meta-description)

```suggestion
    description = "Tiny, portable SOCKS5 server with very moderate resource usage";
```
