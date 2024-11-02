From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] liboprf: init at 0.2.0
Date: Sat, 02 Nov 2024 14:02:39 +0000
Message-ID: <291370.rc1826574570@nixpkgs.nixlore.dev>
In-Reply-To: <291370.patch.a7fcabfb9452@nixpkgs.nixlore.dev>
References: <291370@nixpkgs.nixlore.dev> <291370.patch.a7fcabfb9452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291370#discussion_r1826574570
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/liboprf/package.nix b/pkgs/by-name/li/liboprf/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    make install DESTDIR=$out
> +  '';
> +
> +  meta = with lib; {
> +    description = "liboprf - library providing OPRF and Threshold OPRF based on libsodium";
> +    homepage = "https://github.com/stef/liboprf";
> +    license = licenses.lgpl3;
> +    maintainers = [ maintainers.gepardgame ];

```suggestion
  meta = {
    description = "Library providing OPRF and Threshold OPRF based on libsodium";
    homepage = "https://github.com/stef/liboprf";
    license = lib.licenses.lgpl3;
    maintainers = [ lib.maintainers.gepardgame ];
```
