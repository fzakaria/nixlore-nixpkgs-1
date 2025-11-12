From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] field-monitor: init at 49.1
Date: Wed, 12 Nov 2025 02:23:29 +0000
Message-ID: <392984.rc2516466387@nixpkgs.nixlore.dev>
In-Reply-To: <392984.patch.aaacd1509fc4@nixpkgs.nixlore.dev>
References: <392984@nixpkgs.nixlore.dev> <392984.patch.aaacd1509fc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392984#discussion_r2516466387
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/field-monitor/package.nix b/pkgs/by-name/fi/field-monitor/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +    spice-protocol
> +    spice-gtk
> +    usbredir
> +    libepoxy
> +    libGL
> +    openssl
> +    vte-gtk4
> +    gtk-vnc

Are you sure these are build platform deps? (you can probably check with `strictDeps`)
