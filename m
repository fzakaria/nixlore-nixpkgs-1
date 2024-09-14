From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x2t: init at 8.3.2
Date: Sat, 14 Sep 2024 18:20:04 +0000
Message-ID: <338794.rc1759786162@nixpkgs.nixlore.dev>
In-Reply-To: <338794.rc1741563617@nixpkgs.nixlore.dev>
References: <338794@nixpkgs.nixlore.dev> <338794.rc1741563617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338794#discussion_r1759786162
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/x2/x2t/package.nix b/pkgs/by-name/x2/x2t/package.nix
> @@ -0,0 +1,344 @@
> [...]
> +    cp build/bin/linux_64/debug/x2t $out/bin
> +
> +    cat >$out/bin/DoctRenderer.config <<EOF
> +      <Settings>
> +        <file>${onlyoffice-documentserver}/var/www/onlyoffice/documentserver/sdkjs/common/Native/native.js</file>
> +        <file>${onlyoffice-documentserver}/var/www/onlyoffice/documentserver/sdkjs/common/Native/jquery_native.js</file>
> +
> +        <allfonts>/var/lib/onlyoffice/documentserver/server/FileConverter/bin/AllFonts.js</allfonts>

Yeah, there should be no config files inside /bin
