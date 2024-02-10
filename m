From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] krita: wrap with plugins, krita-plugin-gmic init at 3.2.4.1
Date: Sat, 10 Feb 2024 00:10:03 +0000
Message-ID: <285177.rc1484904339@nixpkgs.nixlore.dev>
In-Reply-To: <285177.rc1484636473@nixpkgs.nixlore.dev>
References: <285177@nixpkgs.nixlore.dev> <285177.rc1484636473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285177#discussion_r1484904339
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/krita/wrapper.nix b/pkgs/applications/graphics/krita/wrapper.nix
> @@ -0,0 +1,28 @@
> +{ libsForQt5
> +, symlinkJoin
> +, makeWrapper
> +, unwrapped ? libsForQt5.callPackage ./. { }
> +, krita-plugin-gmic

Oh I see!
