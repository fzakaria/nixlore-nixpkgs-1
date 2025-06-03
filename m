From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gnome/gcr-ssh-agent: init
Date: Tue, 03 Jun 2025 20:58:47 +0000
Message-ID: <379731.rc2124915788@nixpkgs.nixlore.dev>
In-Reply-To: <379731.patch.69534a22570e@nixpkgs.nixlore.dev>
References: <379731@nixpkgs.nixlore.dev> <379731.patch.69534a22570e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379731#discussion_r2124915788
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/gnome/gcr-ssh-agent.nix b/nixos/modules/services/desktops/gnome/gcr-ssh-agent.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  options = {
> +    services.gnome.gcr-ssh-agent = {
> +      enable = lib.mkOption {
> +        default = config.services.gnome.gnome-keyring.enable;
> +        defaultText = lib.literalExpression "config.services.gnome.gnome-keyring.enable";
> +        example = true;
> +        description = "Whether to enable GCR ssh agent.";

Here and elsewhere in the documentation: is it "ssh agent" or "SSH agent"? I think it's "SSH agent".
