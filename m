From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] compose2nix: init at 0.2.1
Date: Fri, 09 Aug 2024 13:15:27 +0000
Message-ID: <333299.rc1711445668@nixpkgs.nixlore.dev>
In-Reply-To: <333299.patch.d5db6d7d46a3@nixpkgs.nixlore.dev>
References: <333299@nixpkgs.nixlore.dev> <333299.patch.d5db6d7d46a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333299#discussion_r1711445668
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/compose2nix/package.nix b/pkgs/by-name/co/compose2nix/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  fetchFromGitHub,
> +  testers,
> +  compose2nix,
> +}:
> +
> +buildGoModule rec {
> +  pname = "compose2nix";
> +  version = "0.2.1";

```suggestion
  version = "0.2.1";

```
