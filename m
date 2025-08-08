From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gates_of_skeldal: init at 0-unstable-2025-05-02
Date: Fri, 08 Aug 2025 06:29:22 +0000
Message-ID: <403586.rc2262049643@nixpkgs.nixlore.dev>
In-Reply-To: <403586.patch.d8c3572f5549@nixpkgs.nixlore.dev>
References: <403586@nixpkgs.nixlore.dev> <403586.patch.d8c3572f5549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403586#discussion_r2262049643
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gates_of_skeldal/package.nix b/pkgs/by-name/ga/gates_of_skeldal/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "ondra-novak";
> +    repo = "gates_of_skeldal";
> +    rev = "c7b575821c67c373e561909d93165cc55baf2f06";
> +    hash = "sha256-O6vgUyvXm6DupsUsxOlQbksR/GJkRQtUhUbWLn35QYA=";
> +  };
> +

```suggestion

  strictDeps = true;

```
