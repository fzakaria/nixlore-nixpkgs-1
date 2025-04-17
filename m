From: "TheOnlyMrCat" <TheOnlyMrCat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tinyrange: init at 0.3.2
Date: Thu, 17 Apr 2025 10:13:04 +0000
Message-ID: <397534.rc2048655853@nixpkgs.nixlore.dev>
In-Reply-To: <397534.rc2048650127@nixpkgs.nixlore.dev>
References: <397534@nixpkgs.nixlore.dev> <397534.rc2048650127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397534#discussion_r2048655853
X-GitHub-Login: TheOnlyMrCat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tinyrange/package.nix b/pkgs/by-name/ti/tinyrange/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  subPackages = [
> +    "cmd/tinyrange_qemu"
> +    ""
> +  ];
> +
> +  postFixup = ''
> +    wrapProgram $out/bin/tinyrange --prefix PATH : ${lib.makeBinPath [ qemu ]}
> +  '';

Oops, sorry
