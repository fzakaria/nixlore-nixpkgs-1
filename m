From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] tacentview: init at 1.0.46
Date: Mon, 23 Sep 2024 22:09:33 +0000
Message-ID: <341239.rc1772288512@nixpkgs.nixlore.dev>
In-Reply-To: <341239.rc1770741100@nixpkgs.nixlore.dev>
References: <341239@nixpkgs.nixlore.dev> <341239.rc1770741100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341239#discussion_r1772288512
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tacent/package.nix b/pkgs/by-name/ta/tacent/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    longDescription = ''
> +      A C++ library implementing linear algebra, text and file IO, UTF-N conversions,
> +      containers, image loading/saving, image quantization/filtering, command-line parsing, etc.
> +    '';
> +    homepage = "https://github.com/bluescan/tacent";
> +    license = lib.licenses.isc;
> +    maintainers = [ lib.maintainers.PopeRigby ];
> +    platforms = [ lib.platforms.linux ];

The source code has some macos-related macros.

https://github.com/bluescan/tacent/blob/f351820ce64f47298d93ae02f948e25a589e5095/Modules/Foundation/Src/tPlatform.cpp#L27
