From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] earbuds: init at 0.1.9-unstable-2024-06-28
Date: Mon, 28 Oct 2024 11:18:53 +0000
Message-ID: <351860.rc1818884198@nixpkgs.nixlore.dev>
In-Reply-To: <351860.patch.54d6c4b15470@nixpkgs.nixlore.dev>
References: <351860@nixpkgs.nixlore.dev> <351860.patch.54d6c4b15470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351860#discussion_r1818884198
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/earbuds/package.nix b/pkgs/by-name/ea/earbuds/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  ];
> +  buildInputs = [
> +    dbus
> +    libpulseaudio
> +    bluez
> +  ];
> +
> +  noCheck = true;

```suggestion
  doCheck = false;
```
