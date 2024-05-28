From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azote: init at 1.12.9
Date: Tue, 28 May 2024 22:37:03 +0000
Message-ID: <315453.rc1617960860@nixpkgs.nixlore.dev>
In-Reply-To: <315453.patch.ee7d4a595b76@nixpkgs.nixlore.dev>
References: <315453@nixpkgs.nixlore.dev> <315453.patch.ee7d4a595b76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315453#discussion_r1617960860
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/az/azote/package.nix b/pkgs/by-name/az/azote/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    gtk3
> +    libappindicator-gtk3
> +  ];
> +
> +  prePatch = lib.concatStringsSep "\n" [

Usually we just use `+` with multiple `optionalString`s.
