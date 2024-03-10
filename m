From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xephem: init at 4.2.0
Date: Sun, 10 Mar 2024 13:42:14 +0000
Message-ID: <294622.rc1518854766@nixpkgs.nixlore.dev>
In-Reply-To: <294622.patch.96ed2deb2eda@nixpkgs.nixlore.dev>
References: <294622@nixpkgs.nixlore.dev> <294622.patch.96ed2deb2eda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294622#discussion_r1518854766
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xephem/package.nix b/pkgs/by-name/xe/xephem/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +    cp -R fits $out/usr/share/xephem/
> +    cp -R gallery $out/usr/share/xephem/
> +    cp -R help $out/usr/share/xephem/
> +    cp -R lo $out/usr/share/xephem/
> +    mkdir $out/etc
> +    echo "XEphem.ShareDir: $out/usr/share/xephem" > $out/etc/XEphem
> +    mkdir -p $out/usr/share/man/man1
> +    cp xephem.1 $out/usr/share/man/man1/

```suggestion
    installManPage xephem.1
```
