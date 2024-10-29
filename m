From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hiddify-app: init at 2.5.7-unstable-2024-10-30
Date: Tue, 29 Oct 2024 04:20:12 +0000
Message-ID: <352012.rc1820061396@nixpkgs.nixlore.dev>
In-Reply-To: <352012.r2400674826@nixpkgs.nixlore.dev>
References: <352012@nixpkgs.nixlore.dev> <352012.r2400674826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352012#discussion_r1820061396
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hi/hiddify-next/package.nix b/pkgs/by-name/hi/hiddify-next/package.nix
> @@ -0,0 +1,167 @@
> [...]
> +  '';
> +
> +  preFixup = ''
> +    patchelf --shrink-rpath --allowed-rpath-prefixes "$NIX_STORE" $out/app/${pname}/lib/lib*.so
> +  '';
> +
> +  meta = {
> +    description = "Multi-platform auto-proxy client, supporting Sing-box, X-ray, TUIC, Hysteria, Reality, Trojan, SSH etc. It’s an open-source, secure and ad-free";

```suggestion
    description = "Multi-platform auto-proxy client, supporting Sing-box, X-ray, TUIC, Hysteria, Reality, Trojan, SSH etc";
```

Too long
