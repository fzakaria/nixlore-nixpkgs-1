From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastlane: 2.220.0 -> 2.227.0
Date: Fri, 18 Apr 2025 15:24:33 +0000
Message-ID: <390795.rc2050768956@nixpkgs.nixlore.dev>
In-Reply-To: <390795.rc2049644840@nixpkgs.nixlore.dev>
References: <390795@nixpkgs.nixlore.dev> <390795.rc2049644840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390795#discussion_r2050768956
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/fastlane/Gemfile b/pkgs/tools/admin/fastlane/Gemfile
> @@ -1,2 +1,4 @@
>  source 'https://rubygems.org'
>  gem 'fastlane'
> +
> +gem "abbrev", "~> 0.1.2"

My reason for backporting was vulnerabilities being fixed, I am not familiar enough with ruby and gems to tell whether this was a breaking change or not.
