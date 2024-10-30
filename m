From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jinja-lsp: init at 0.1.81
Date: Wed, 30 Oct 2024 10:14:25 +0000
Message-ID: <341074.rc1822291205@nixpkgs.nixlore.dev>
In-Reply-To: <341074.patch.de35bdd7aaf6@nixpkgs.nixlore.dev>
References: <341074@nixpkgs.nixlore.dev> <341074.patch.de35bdd7aaf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341074#discussion_r1822291205
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -12334,6 +12334,13 @@
> [...]
>      name = "Lynn Dong";
>    };
> +  lytedev = {
> +    email = "daniel+nixpkgs@gmail.com";
> +    github = "lytedev";
> +    githubId = 508402;
> +    name = "Daniel Flanagan";
> +    keys = [ { fingerprint = "823E B345 6C62 D193 8904  2027 5B20 20A0 F992 1EF4"; } ];

Only needed if you sign your git commits.
