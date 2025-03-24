From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chatbox: init at 1.11.3
Date: Mon, 24 Mar 2025 08:36:45 +0000
Message-ID: <360718.rc2009708152@nixpkgs.nixlore.dev>
In-Reply-To: <360718.rc2001714179@nixpkgs.nixlore.dev>
References: <360718@nixpkgs.nixlore.dev> <360718.rc2001714179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360718#discussion_r2009708152
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chatbox/package.nix b/pkgs/by-name/ch/chatbox/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  };
> +
> +  appimageContents = appimageTools.extract { inherit pname version src; };
> +in
> +appimageTools.wrapType2 {
> +  inherit pname version src;
> +
> +  extraInstallCommands = ''

Yes. `${pname}` is usually only incidentally correct.
