From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kolla: init at 18.1.0
Date: Tue, 06 Aug 2024 11:36:22 +0000
Message-ID: <332693.rc1705382791@nixpkgs.nixlore.dev>
In-Reply-To: <332693.patch.d73d70261f6b@nixpkgs.nixlore.dev>
References: <332693@nixpkgs.nixlore.dev> <332693.patch.d73d70261f6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332693#discussion_r1705382791
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/kolla/package.nix b/pkgs/by-name/ko/kolla/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +
> +  pyproject = true;
> +
> +  src = fetchgit {
> +    url = "https://opendev.org/openstack/kolla";
> +    hash = "sha256-jLD6ILihymQlWkkpGYC4OX8BKLpQurAK6Y5Xpju+QAI=";
> +    rev = version;
> +  };

Can we use fetchGitea here? They look compatible at first glance. Fetching a tarball would be a lot cheaper.
