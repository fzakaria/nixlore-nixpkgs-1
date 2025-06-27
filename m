From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gh-signoff: init at 0.2.1
Date: Fri, 27 Jun 2025 07:46:27 +0000
Message-ID: <420446.rc2171079856@nixpkgs.nixlore.dev>
In-Reply-To: <420446.patch.0619df716ed7@nixpkgs.nixlore.dev>
References: <420446@nixpkgs.nixlore.dev> <420446.patch.0619df716ed7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420446#discussion_r2171079856
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/gh-signoff/package.nix b/pkgs/by-name/gh/gh-signoff/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    rev = "24f274070c9dfbb3916347dbf6f9d38d4fb64eca"; # Repo didn't have a valid Git tag for specific version
> +    hash = "sha256-jqRbh4To6uHoohkNZrzgmGWOBp/Mahmjm5NwXjmshhM=";
> +  };
> +
> +  nativeBuildInputs = [
> +    makeWrapper
> +  ];
> +

```suggestion

  buildInputs = [ bash ];
  
  strictDeps = true;

```
