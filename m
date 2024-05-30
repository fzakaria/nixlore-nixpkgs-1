From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] simpleBluez: init at 0.7.3, simpleDBus: init at 0.7.3, zmkBATx: init at 1.0.1
Date: Thu, 30 May 2024 18:14:38 +0000
Message-ID: <315844.rc1621235477@nixpkgs.nixlore.dev>
In-Reply-To: <315844.rc1621206856@nixpkgs.nixlore.dev>
References: <315844@nixpkgs.nixlore.dev> <315844.rc1621206856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315844#discussion_r1621235477
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zm/zmkBATx/package.nix b/pkgs/by-name/zm/zmkBATx/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    dbus.lib
> +    simpleBluez
> +    simpleDBus
> +  ];
> +
> +  configureFlags = [ "PREFIX=$out" ];
> +
> +  patchPhase = ''

Don't have strong opinion about this, done.
