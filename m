From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] githooks: init at 3.0.1
Date: Fri, 26 Apr 2024 08:35:11 +0000
Message-ID: <306125.rc1580680521@nixpkgs.nixlore.dev>
In-Reply-To: <306125.rc1575897009@nixpkgs.nixlore.dev>
References: <306125@nixpkgs.nixlore.dev> <306125.rc1575897009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306125#discussion_r1580680521
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/githooks/package.nix b/pkgs/by-name/gi/githooks/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +  ldflags = [
> +    "-s" # Disable symbole table.
> +    "-w" # Disable DWARF generation.
> +  ];
> +
> +  tags = ["package_manager_enabled"];
> +
> +  doCheck = false;

Have you run the tests? Do them work on your machine? Can you only skip tests that need to be containerized?
