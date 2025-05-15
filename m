From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noi: init at 0.4.0
Date: Thu, 15 May 2025 13:44:19 +0000
Message-ID: <403196.rc2091212193@nixpkgs.nixlore.dev>
In-Reply-To: <403196.patch.329c2dc6b8b0@nixpkgs.nixlore.dev>
References: <403196@nixpkgs.nixlore.dev> <403196.patch.329c2dc6b8b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403196#discussion_r2091212193
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noi/package.nix b/pkgs/by-name/no/noi/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  };
> +
> +  extraInstallCommands =
> +    let
> +      contents = appimageTools.extract { inherit pname version src; };
> +    in
> +    ''
> +      install -m 644 -D ${contents}/Noi.desktop -t $out/share/applications

I guess there's no corresponding icon?
