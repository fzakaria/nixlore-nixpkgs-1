From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {shoko-webui,shoko,nixos/shoko}: init
Date: Sat, 26 Apr 2025 20:31:36 +0000
Message-ID: <350065.rc2061602764@nixpkgs.nixlore.dev>
In-Reply-To: <350065.patch.59406af63f84@nixpkgs.nixlore.dev>
References: <350065@nixpkgs.nixlore.dev> <350065.patch.59406af63f84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350065#discussion_r2061602764
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/shoko.nix b/nixos/modules/services/misc/shoko.nix
> @@ -0,0 +1,87 @@
> [...]
> +        '';
> +
> +      serviceConfig = {
> +        Type = "simple";
> +
> +        DynamicUser = true;
> +        StateDirectory = "shoko";
> +        StateDirectoryMode = 750;

It's a good practice to add some hardening flags, see https://nixos.wiki/wiki/Systemd_Hardening.

But I don't want to further delay this PR so feel free to skip it.
