From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] junest: init at 7.4.8
Date: Thu, 25 Apr 2024 22:28:09 +0000
Message-ID: <306644.rc1580203896@nixpkgs.nixlore.dev>
In-Reply-To: <306644.patch.5b10517e438a@nixpkgs.nixlore.dev>
References: <306644@nixpkgs.nixlore.dev> <306644.patch.5b10517e438a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306644#discussion_r1580203896
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/junest/package.nix b/pkgs/by-name/ju/junest/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    cp -r $src/bin/ $out/
> +    cp -r $src/lib/ $out/
> +  '';
> +
> +  meta = {
> +    description = "Arch distro that runs on top of another without root";
> +    homepage = "https://github.com/fsquillace/junest";
> +    license = lib.licenses.gpl3;

https://discourse.nixos.org/t/lib-licenses-gpl3-co-are-now-deprecated/8206
