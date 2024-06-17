From: "heisfer" <heisfer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cwtch-ui: init at 1.15.0
Date: Mon, 17 Jun 2024 02:04:36 +0000
Message-ID: <320396.rc1642066230@nixpkgs.nixlore.dev>
In-Reply-To: <320396.patch.73307b55a1e5@nixpkgs.nixlore.dev>
References: <320396@nixpkgs.nixlore.dev> <320396.patch.73307b55a1e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320396#discussion_r1642066230
X-GitHub-Login: heisfer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cw/cwtch-ui/package.nix b/pkgs/by-name/cw/cwtch-ui/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  postInstall = ''
> +    mkdir -p $out/share/applications
> +    sed "s|PREFIX|$out|" linux/cwtch.template.desktop >$out/share/applications/cwtch.desktop
> +  '';
> +
> +  meta = with lib; {
> +    description = "A decentralized, privacy-preserving, multi-party messaging app";
> +    homePage = "https://cwtch.im/";

`homepage` lowercase
