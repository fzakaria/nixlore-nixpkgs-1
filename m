From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] drbd: 9.19.1 -> 9.27.0 (utils), 9.2.7 kernel driver added
Date: Sat, 06 Jan 2024 02:29:10 +0000
Message-ID: <278984.r1807159878@nixpkgs.nixlore.dev>
In-Reply-To: <278984@nixpkgs.nixlore.dev>
References: <278984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278984#pullrequestreview-1807159878
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the maintainer entry looks good. but please follow our commit conventions and try keeping a atomic commit history. For example the commit adding your self as maintainer should be called `maintainers: add birkb` and things like package updates should be called `$package: $old_versoin -> $new_version`
