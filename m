From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audiveris: init at 5.3.1
Date: Sun, 28 Dec 2025 19:18:55 +0000
Message-ID: <282848.rc2649880219@nixpkgs.nixlore.dev>
In-Reply-To: <282848.rc2280062602@nixpkgs.nixlore.dev>
References: <282848@nixpkgs.nixlore.dev> <282848.rc2280062602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282848#discussion_r2649880219
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/audiveris/package.nix b/pkgs/by-name/au/audiveris/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +    gradle
> +    makeWrapper
> +  ];
> +
> +  src = fetchFromGitHub {
> +    owner = "Audiveris";
> +    repo = "audiveris";
> +    rev = "${finalAttrs.version}";

`"${foo}"` is also bad practice when you can just write `foo`.
