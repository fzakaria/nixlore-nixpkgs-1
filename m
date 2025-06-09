From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers: add martinhrvn gosearch: init at 0-unstable-2024-04-28
Date: Mon, 09 Jun 2025 13:58:16 +0000
Message-ID: <402643.rc2135777654@nixpkgs.nixlore.dev>
In-Reply-To: <402643.patch.500b8db5a635@nixpkgs.nixlore.dev>
References: <402643@nixpkgs.nixlore.dev> <402643.patch.500b8db5a635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402643#discussion_r2135777654
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gosearch/package.nix b/pkgs/by-name/go/gosearch/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "ibnaleem";
> +    repo = "gosearch";
> +    rev = "b7add6092295081c89d2537767ded26e4f7d671c";
> +    hash = "sha256-0J5khhztNA1fToNTQ9WT5DWvxZ5jEmyHcy/4Lti8ry8=";
> +  };
> +  subPackages = [ "." ];
> +  vendorHash = "sha256-b7K9gs/M2XEUUan6LVkSZnEHq1vnztKmg5e6ncEVzr4=";

```suggestion
  vendorHash = "sha256-b7K9gs/M2XEUUan6LVkSZnEHq1vnztKmg5e6ncEVzr4=";

```
