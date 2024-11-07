From: "flandweber" <flandweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] domino-chain: init at 1.1
Date: Thu, 07 Nov 2024 22:16:03 +0000
Message-ID: <315862.rc1833442151@nixpkgs.nixlore.dev>
In-Reply-To: <315862.rc1822353316@nixpkgs.nixlore.dev>
References: <315862@nixpkgs.nixlore.dev> <315862.rc1822353316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315862#discussion_r1833442151
X-GitHub-Login: flandweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/domino-chain/package.nix b/pkgs/by-name/do/domino-chain/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "Rearrange dominoes on different platforms to start a chain reaction. https://domino-chain.gitlab.io";
> +    homepage = "https://domino-chain.gitlab.io/";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ fgaz ];
> +    mainProgram = "domino-chain";

I wasn't aware of that, thanks!
