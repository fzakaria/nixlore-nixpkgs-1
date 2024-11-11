From: "felixdorn" <felixdorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] package-version-server: init at 0.0.7
Date: Mon, 11 Nov 2024 17:12:23 +0000
Message-ID: <353527.rc1836980615@nixpkgs.nixlore.dev>
In-Reply-To: <353527.rc1836495069@nixpkgs.nixlore.dev>
References: <353527@nixpkgs.nixlore.dev> <353527.rc1836495069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353527#discussion_r1836980615
X-GitHub-Login: felixdorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/package-version-server/package.nix b/pkgs/by-name/pa/package-version-server/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  ];
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = {
> +    description = "A language server that handles hover information in package.json files";

Yeah, I've read the guidelines.  I'll make the change, since it's enforced, apparently.

Do you have a post or something that explains the reasoning behind this? This is a very weird convention, and I don't think it's a good one.
