From: "debling" <debling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] river-ultitile: init at 1.3.0
Date: Sun, 22 Jun 2025 20:13:55 +0000
Message-ID: <419073.rc2160475060@nixpkgs.nixlore.dev>
In-Reply-To: <419073.rc2160452654@nixpkgs.nixlore.dev>
References: <419073@nixpkgs.nixlore.dev> <419073.rc2160452654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419073#discussion_r2160475060
X-GitHub-Login: debling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -5986,6 +5986,13 @@
> [...]
>    };
> +  debling = {
> +    name = "Denilson S. Ebling";
> +    email = "d.ebling8@gmail.com";
> +    github = "debling";
> +    githubId = 32403873;
> +    keys = [ { fingerprint = "3EDD 9C88 B0F2 58F8 C25F  5D2C CCBC 8AA1 AF06 2142"; } ];
> +  };

fixed, rebased the commits and followed the commit convention "maintainers: add <handle>"
