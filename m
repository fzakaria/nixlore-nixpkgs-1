From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] overturemaps: init at 0.9.0
Date: Fri, 30 Aug 2024 04:10:18 +0000
Message-ID: <338317.rc1737884416@nixpkgs.nixlore.dev>
In-Reply-To: <338317.patch.e19c4033d0a2@nixpkgs.nixlore.dev>
References: <338317@nixpkgs.nixlore.dev> <338317.patch.e19c4033d0a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338317#discussion_r1737884416
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -4226,6 +4226,13 @@
> [...]
>    };
> +  crimeminister = {
> +    email = "robert@crimeminister.org";
> +    name = "Robert Medeiros";
> +    github = "crimeminister";
> +    githubId = 29072;
> +    keys = [ { fingerprint = "E3BD A35E 590A 8D29 701A  9723 F448 7FA0 4BC6 44F2"; } ];
> +  };

please split this out into a separate initial commit `maintainers: add crimeminister`
