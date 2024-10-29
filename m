From: "griffi-gh" <griffi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] earbuds: init at 0.1.9-unstable-2024-06-28
Date: Tue, 29 Oct 2024 10:58:03 +0000
Message-ID: <351860.rc1820578164@nixpkgs.nixlore.dev>
In-Reply-To: <351860.rc1820044689@nixpkgs.nixlore.dev>
References: <351860@nixpkgs.nixlore.dev> <351860.rc1820044689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351860#discussion_r1820578164
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/earbuds/package.nix b/pkgs/by-name/ea/earbuds/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  buildInputs = [
> +    dbus
> +    libpulseaudio
> +    bluez
> +  ];
> +
> +  doCheck = false;

> Please state reason in comment (Also are all tests failing?)

there are no unit or integration tests present in the application (?)
