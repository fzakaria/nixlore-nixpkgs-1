From: "Steinhagen" <Steinhagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wordpress: 6.6.2 -> 6.7
Date: Sun, 17 Nov 2024 13:58:59 +0000
Message-ID: <356449.c2481277010@nixpkgs.nixlore.dev>
In-Reply-To: <356449@nixpkgs.nixlore.dev>
References: <356449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356449#issuecomment-2481277010
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please add a line like this for `wordpress_6_6` in `pkgs/top-level/aliases.nix`, thanks!
> 
> https://github.com/NixOS/nixpkgs/blob/4d9668e9e85623152c91bb821f514cff27060d90/pkgs/top-level/aliases.nix#L1311

Done.

Also, the languages have not been updated in this PR, due to upstream not uploading the packages in their official SVN for the 6.7 release: https://i18n.svn.wordpress.org/core/
