From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kolla: init at 18.1.0
Date: Tue, 06 Aug 2024 19:59:16 +0000
Message-ID: <332693.rc1706047947@nixpkgs.nixlore.dev>
In-Reply-To: <332693.rc1705382791@nixpkgs.nixlore.dev>
References: <332693@nixpkgs.nixlore.dev> <332693.rc1705382791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332693#discussion_r1706047947
X-GitHub-Login: SuperSandro2000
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

I think in other places I have used the github mirror.
