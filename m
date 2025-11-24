From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] field-monitor: init at 49.1
Date: Mon, 24 Nov 2025 18:58:37 +0000
Message-ID: <392984.rc2557372312@nixpkgs.nixlore.dev>
In-Reply-To: <392984.rc2557355427@nixpkgs.nixlore.dev>
References: <392984@nixpkgs.nixlore.dev> <392984.rc2557355427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392984#discussion_r2557372312
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/field-monitor/package.nix b/pkgs/by-name/fi/field-monitor/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +    appstream-glib
> +    wrapGAppsHook4
> +    blueprint-compiler
> +    libxml2
> +    spice-protocol
> +    spice-gtk
> +    usbredir
> +    libepoxy

Sorry I somehow pushed an old state in between and now lost the proper commits. I have to check on my other PC later. Very annoying. I fixed all of that and even added strictDeps.

Made PR draft for now. Will fix in a few hours.
