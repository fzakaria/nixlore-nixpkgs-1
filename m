From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spider: init at 2.33.11
Date: Tue, 18 Mar 2025 15:36:53 +0000
Message-ID: <389848.rc2001346829@nixpkgs.nixlore.dev>
In-Reply-To: <389848.rc2001281189@nixpkgs.nixlore.dev>
References: <389848@nixpkgs.nixlore.dev> <389848.rc2001281189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389848#discussion_r2001346829
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spider/package.nix b/pkgs/by-name/sp/spider/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +    "--skip=website::test_crawl_subdomains"
> +    "--skip=website::test_crawl_tld"
> +    "--skip=website::test_respect_robots_txt"
> +    "--skip=page::parse_links"
> +    "--skip=page::test_status_code"
> +    "--skip=pdl_is_fresh"
> +    "--skip=verify_revision_available"
> +  ];

Why did you add more tests than the one listed in my comment? Were they failing too?
Also, I think that it is relevant to mention that it is a sandbox limitation. You have only written the error message.
