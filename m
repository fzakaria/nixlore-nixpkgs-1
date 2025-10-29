From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z-library-desktop: init at 3.1.0
Date: Wed, 29 Oct 2025 00:27:22 +0000
Message-ID: <399610.rc2471425984@nixpkgs.nixlore.dev>
In-Reply-To: <399610.rc2471401228@nixpkgs.nixlore.dev>
References: <399610@nixpkgs.nixlore.dev> <399610.rc2471401228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399610#discussion_r2471425984
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/z-/z-library-desktop/update.rb b/pkgs/by-name/z-/z-library-desktop/update.rb
> @@ -0,0 +1,79 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i ruby -p ruby ruby.gems.nokogiri

Nokogiri is a very nice API for HTML scraping. In theory it can be written in a shell script, but it will be lengthy and hard to write and maintain.
