From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kahip: init at 3.18
Date: Sun, 20 Apr 2025 01:17:26 +0000
Message-ID: <400133.rc2051611438@nixpkgs.nixlore.dev>
In-Reply-To: <400133.rc2051611283@nixpkgs.nixlore.dev>
References: <400133@nixpkgs.nixlore.dev> <400133.rc2051611283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400133#discussion_r2051611438
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kahip/package.nix b/pkgs/by-name/ka/kahip/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  meta = {
> +    homepage = "https://kahip.github.io/";
> +    downloadPage = "https://github.com/KaHIP/KaHIP/";
> +    changelog = "https://github.com/KaHIP/KaHIP/releases/tag/v${finalAttrs.version}";
> +    description = "Karlsruhe HIGH Quality Partitioning";
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.unix;
> +    maintainers = with lib.maintainers; [ qbisi ];

I have not test the functionality of its binary program,
I merely use kahip as a lib of fenics-dolfnix buildInputs.
Some fenics-dolfnix check will cover the usage of the kahip lib.
