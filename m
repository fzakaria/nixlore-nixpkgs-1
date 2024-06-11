From: "Tochiaha" <Tochiaha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ophcrack-cli: init at 3.8.0
Date: Tue, 11 Jun 2024 22:55:45 +0000
Message-ID: <290113.rc1635565016@nixpkgs.nixlore.dev>
In-Reply-To: <290113.rc1635525650@nixpkgs.nixlore.dev>
References: <290113@nixpkgs.nixlore.dev> <290113.rc1635525650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290113#discussion_r1635565016
X-GitHub-Login: Tochiaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/ophcrack-cli/package.nix b/pkgs/by-name/op/ophcrack-cli/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +  '';
> +
> +  postInstall = ''
> +    mv $out/bin/ophcrack $out/bin/ophcrack-cli
> +  '';
> +
> +  meta = with lib; {
> +    description = "Password crack based on the faster time-memory trade-off. With MySQL and Cisco PIX Algorithm patches";

Ok i have used short description used by similar distro in [Repology](https://repology.org/project/ophcrack/packages).
