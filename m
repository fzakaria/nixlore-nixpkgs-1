From: "yliceee" <yliceee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mouse-actions: init at 0.4.4
Date: Thu, 25 Jan 2024 09:12:31 +0000
Message-ID: <265056.rc1466060555@nixpkgs.nixlore.dev>
In-Reply-To: <265056.rc1461311916@nixpkgs.nixlore.dev>
References: <265056@nixpkgs.nixlore.dev> <265056.rc1461311916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265056#discussion_r1466060555
X-GitHub-Login: yliceee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mouse-actions/package.nix b/pkgs/by-name/mo/mouse-actions/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  cargoHash = "sha256-5SUVZlrXIPtlu9KBzucZDCp5t5t8Z4/Nfht2Pw5agVI=";
> +
> +  buildInputs = [
> +    libX11
> +    libXi
> +    libXtst
> +    libevdev
> +  ];

Alright, it seems that everyone in this thread agrees this package is effectively linux-only. I'll mark it as resolved.
