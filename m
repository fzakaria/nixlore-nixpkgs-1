From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] field-monitor: init at 49.1
Date: Wed, 12 Nov 2025 12:03:58 +0000
Message-ID: <392984.rc2518037605@nixpkgs.nixlore.dev>
In-Reply-To: <392984.rc2516466387@nixpkgs.nixlore.dev>
References: <392984@nixpkgs.nixlore.dev> <392984.rc2516466387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392984#discussion_r2518037605
X-GitHub-Login: theCapypara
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

I got confused about the purpose of `nativeBuildInputs`. Thanks for the hint, I fixed everything and also just enabled `strictDeps`.
