From: "amesgen" <amesgen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cddl: 0.12.9 -> 0.12.11
Date: Sat, 12 Jul 2025 17:35:02 +0000
Message-ID: <406456.rc2202839802@nixpkgs.nixlore.dev>
In-Reply-To: <406456.patch.df60c7d7a168@nixpkgs.nixlore.dev>
References: <406456@nixpkgs.nixlore.dev> <406456.patch.df60c7d7a168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406456#discussion_r2202839802
X-GitHub-Login: amesgen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cd/cddl/Gemfile b/pkgs/by-name/cd/cddl/Gemfile
> @@ -1,2 +1,4 @@
>  source 'https://rubygems.org'
>  gem 'cddl'
> +
> +gem "base64", "~> 0.2.0"

Since this PR was opened, 0.3.0 has been released.

Maybe also mention that this is for compatibility with Ruby 3.4?

(Ideally, this would be upstreamed, but the repo mentioned in the gem https://github.com/cabo/cddl isn't available.)
