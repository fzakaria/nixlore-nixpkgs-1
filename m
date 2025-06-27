From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushellPlugins.file: init at 0.16.0
Date: Fri, 27 Jun 2025 21:51:26 +0000
Message-ID: <420247.rc2172913799@nixpkgs.nixlore.dev>
In-Reply-To: <420247.patch.6901f61c61bf@nixpkgs.nixlore.dev>
References: <420247@nixpkgs.nixlore.dev> <420247.patch.6901f61c61bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420247#discussion_r2172913799
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/nushell/plugins/file.nix b/pkgs/shells/nushell/plugins/file.nix
> @@ -0,0 +1,46 @@
> [...]
> +        touch $out
> +        ${nu} -n -c "plugin add --plugin-config $out ${plugin}"
> +        ${nu} -n -c "plugin use --plugin-config $out file"
> +      '';
> +  };
> +
> +  meta = {
> +    description = "Nushell plugin that examines a file's magic number to identify its type and gather associated information";

This description is rather long. I'd make it "Nushell plugins that identifies file types"
