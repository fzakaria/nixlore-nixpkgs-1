From: "peterablehmann" <peterablehmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/routinator: init module
Date: Sat, 08 Feb 2025 15:45:16 +0000
Message-ID: <380046.rc1947848452@nixpkgs.nixlore.dev>
In-Reply-To: <380046.rc1947835808@nixpkgs.nixlore.dev>
References: <380046@nixpkgs.nixlore.dev> <380046.rc1947835808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380046#discussion_r1947848452
X-GitHub-Login: peterablehmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/routinator.nix b/nixos/modules/services/networking/routinator.nix
> @@ -0,0 +1,71 @@
> [...]
> +      '';
> +      description = ''
> +
> +        Configuration for Routinator 3000, see <https://routinator.docs.nlnetlabs.nl/en/stable/manual-page.html#configuration-file> for options
> +      '';
> +      default = {
> +        repository-dir = "/var/lib/routinator/rpki-cache";
> +        rtr-listen = [ "127.0.0.1:3323" ];

Probably yes. I would personally leave it that way as according to the Routinator Docs it's the default config shipped in other distros packages.
https://routinator.docs.nlnetlabs.nl/en/stable/configuration.html#setup-when-installed-from-a-package
