From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] journalist: init at 1.0.0-unstable-2024-05-28
Date: Sun, 09 Jun 2024 00:16:59 +0000
Message-ID: <318324.rc1632136482@nixpkgs.nixlore.dev>
In-Reply-To: <318324.rc1632130955@nixpkgs.nixlore.dev>
References: <318324@nixpkgs.nixlore.dev> <318324.rc1632130955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318324#discussion_r1632136482
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jo/journalist/package.nix b/pkgs/by-name/jo/journalist/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "An RSS aggregator";
> +    homepage = "https://github.com/mrusme/journalist";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ moraxyc ];
> +    mainProgram = "journalist";

I added it on top.

Language server is pretty good in this case😄
