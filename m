From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cups-brother-dcpt310: init at 1.0.1
Date: Mon, 20 May 2024 22:02:20 +0000
Message-ID: <309096.rc1607335994@nixpkgs.nixlore.dev>
In-Reply-To: <309096.patch.45641b910784@nixpkgs.nixlore.dev>
References: <309096@nixpkgs.nixlore.dev> <309096.patch.45641b910784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309096#discussion_r1607335994
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cups-brother-dcpt310/package.nix b/pkgs/by-name/cu/cups-brother-dcpt310/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +    rm "$out/opt/brother/Printers/dcpt310/cupswrapper/cupswrapperdcpt310"
> +
> +    mkdir -p "$out/lib/cups/filter" "$out/share/cups/model"
> +
> +    ln -s "$out/opt/brother/Printers/dcpt310/cupswrapper/brother_lpdwrapper_dcpt310" \
> +      "$out/lib/cups/filter/brother_lpdwrapper_dcpt310"
> +    ln -s "$out/opt/brother/Printers/dcpt310/cupswrapper/brother_dcpt310_printer_en.ppd" \
> +      "$out/share/cups/model/brother_dcpt310_printer_en.ppd"

IIRC relative paths are preferred for symlinks.
