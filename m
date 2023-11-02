From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mouse-actions: init at 0.4.4
Date: Thu, 02 Nov 2023 23:06:25 +0000
Message-ID: <265056.rc1380872897@nixpkgs.nixlore.dev>
In-Reply-To: <265056.patch.28614f6861af@nixpkgs.nixlore.dev>
References: <265056@nixpkgs.nixlore.dev> <265056.patch.28614f6861af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265056#discussion_r1380872897
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mouse-actions/package.nix b/pkgs/by-name/mo/mouse-actions/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    libXi
> +    libXtst
> +    libevdev
> +  ];
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +    virtualgl

```suggestion
```
The package builds successfully without virtualgl.
