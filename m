From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipam: init at 0.3.0-1
Date: Mon, 18 Dec 2023 23:15:54 +0000
Message-ID: <274943.rc1430741023@nixpkgs.nixlore.dev>
In-Reply-To: <274943.rc1429114887@nixpkgs.nixlore.dev>
References: <274943@nixpkgs.nixlore.dev> <274943.rc1429114887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274943#discussion_r1430741023
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ip/ipam/package.nix b/pkgs/by-name/ip/ipam/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +      --fish <($out/bin/ipam completion fish) \
> +      --zsh <($out/bin/ipam completion zsh)
> +  '';
> +
> +  meta = with lib; {
> +    description = "A cli based IPAM written in Go with PowerDNS support";
> +    homepage = "https://ipam.lauka.net/";
> +    license = licenses.gpl3Only;

yeah sorry I wanted to change it but messed up, should be fixed now.
