From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipam: init at 0.3.0-1
Date: Mon, 18 Dec 2023 08:10:07 +0000
Message-ID: <274943.rc1429641060@nixpkgs.nixlore.dev>
In-Reply-To: <274943.rc1429114887@nixpkgs.nixlore.dev>
References: <274943@nixpkgs.nixlore.dev> <274943.rc1429114887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274943#discussion_r1429641060
X-GitHub-Login: katexochen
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

@Janik-Haag you didn't address this suggestion but resolved, does that mean you think source is `gpl3Only`?
