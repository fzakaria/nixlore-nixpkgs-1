From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] yuki-iptv: init at 0.0.15
Date: Tue, 29 Oct 2024 06:55:07 +0000
Message-ID: <351691.rc1820184435@nixpkgs.nixlore.dev>
In-Reply-To: <351691.patch.cabeb5a8c818@nixpkgs.nixlore.dev>
References: <351691@nixpkgs.nixlore.dev> <351691.patch.cabeb5a8c818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351691#discussion_r1820184435
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yu/yuki-iptv/package.nix b/pkgs/by-name/yu/yuki-iptv/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "IPTV player with EPG support";
> +    license = licenses.cc-by-40;
> +    platforms = platforms.linux;
> +    homepage = "https://codeberg.org/liya/yuki-iptv";
> +  };

```suggestion
  meta = {
    description = "IPTV player with EPG support";
    license = lib.licenses.cc-by-40;
    platforms = lib.platforms.linux;
    homepage = "https://codeberg.org/liya/yuki-iptv";
  };
```

Also missing `maintainers` and `mainProgram`
