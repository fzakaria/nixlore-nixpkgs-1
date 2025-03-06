From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exiled-exchange-2: init at 0.9.4
Date: Thu, 06 Mar 2025 07:26:15 +0000
Message-ID: <378980.rc1982824808@nixpkgs.nixlore.dev>
In-Reply-To: <378980.rc1965883467@nixpkgs.nixlore.dev>
References: <378980@nixpkgs.nixlore.dev> <378980.rc1965883467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378980#discussion_r1982824808
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/exiled-exchange-2/package.nix b/pkgs/by-name/ex/exiled-exchange-2/package.nix

There was [v0.7.0-dev](https://github.com/Kvan7/Exiled-Exchange-2/releases/tag/v0.7.0-dev). That is why I added the regex. And interesting that it did not work. It should. The regex says match anything that does not contain `-` which is used in semantic versioning for versions which are not the main releases. But let us leave it as it is now and see what happens. It is always up to you, the maintainer, to merge any automatic updates. If the automatic update is incorrect due to including also dev versions, we can further adjust the regex.
