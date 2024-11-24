From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docuseal: init at 2.1.7
Date: Sun, 24 Nov 2024 13:19:26 +0000
Message-ID: <266880.rc1855449043@nixpkgs.nixlore.dev>
In-Reply-To: <266880.patch.c70a1e268dc2@nixpkgs.nixlore.dev>
References: <266880@nixpkgs.nixlore.dev> <266880.patch.c70a1e268dc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266880#discussion_r1855449043
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/docuseal/Gemfile b/pkgs/by-name/do/docuseal/Gemfile
> @@ -0,0 +1,74 @@
> +# frozen_string_literal: true
> +
> +source 'https://rubygems.org'
> +
> +ruby '3.3.4'

This ruby version is too old for the new nixpkgs (try rebasing your PR branch on master to see the error).
