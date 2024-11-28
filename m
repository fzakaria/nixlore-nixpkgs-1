From: "AJChapman" <AJChapman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python312Packages.crewai: init at 0.80.0
Date: Thu, 28 Nov 2024 06:40:43 +0000
Message-ID: <359718.rc1861591744@nixpkgs.nixlore.dev>
In-Reply-To: <359718.rc1861554785@nixpkgs.nixlore.dev>
References: <359718@nixpkgs.nixlore.dev> <359718.rc1861554785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359718#discussion_r1861591744
X-GitHub-Login: AJChapman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/crewai-tools/default.nix b/pkgs/development/python-modules/crewai-tools/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +  beautifulsoup4,
> +  selenium,
> +  docx2txt,
> +  docker,
> +  embedchain,
> +}:
> +
> +let

I can remove the unnecessary `let...in` clauses; they were just in imitation of existing packages.

I don't quite understand the comment about `rec`. You *do* recommend it, but usually do not? I am using it so I can reuse the `version` attribute in the `rev` attribute of `fetchFromGitHub`. I can remove at least one instance though.
