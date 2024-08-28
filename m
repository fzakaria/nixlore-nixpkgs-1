From: "aqrln" <aqrln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {prisma,prisma-engines}: 5.16.1 -> 5.18.0
Date: Wed, 28 Aug 2024 08:44:25 +0000
Message-ID: <337521.rc1734257007@nixpkgs.nixlore.dev>
In-Reply-To: <337521.rc1733480042@nixpkgs.nixlore.dev>
References: <337521@nixpkgs.nixlore.dev> <337521.rc1733480042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337521#discussion_r1734257007
X-GitHub-Login: aqrln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prisma/package.nix b/pkgs/by-name/pr/prisma/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +    cli = callPackage ./test-cli.nix { };
> +  };
> +
> +  meta = with lib; {
> +    description = "Next-generation ORM for Node.js and TypeScript";
> +    homepage = "https://www.prisma.io/";
> +    license = licenses.asl20;
> +    maintainers = [ ];

Add me here please (`aqrln`).
