From: "Tochiaha" <Tochiaha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ophcrack-cli: init at 3.8.0
Date: Mon, 26 Feb 2024 09:39:24 +0000
Message-ID: <290113.rc1502301712@nixpkgs.nixlore.dev>
In-Reply-To: <290113.rc1501698638@nixpkgs.nixlore.dev>
References: <290113@nixpkgs.nixlore.dev> <290113.rc1501698638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290113#discussion_r1502301712
X-GitHub-Login: Tochiaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/ophcrack-cli/package.nix b/pkgs/by-name/op/ophcrack-cli/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    mv $out/bin/ophcrack $out/bin/ophcrack-cli
> +  '';
> +
> +  meta = with lib; {
> +    description = "Password crack based on the faster time-memory trade-off. With MySQL and Cisco PIX Algorithm patches";
> +    homepage = "https://ophcrack.sourceforge.io";
> +    changelog = "https://salsa.debian.org/pkg-security-team/ophcrack/-/blob/${src.rev}/ChangeLog";
> +    license = with licenses; [ openssl gpl2Only ];

Thank you
