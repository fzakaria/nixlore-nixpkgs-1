From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] julia_110: init at 1.10.0
Date: Thu, 11 Jan 2024 08:44:43 +0000
Message-ID: <280153.r1814979985@nixpkgs.nixlore.dev>
In-Reply-To: <280153@nixpkgs.nixlore.dev>
References: <280153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280153#pullrequestreview-1814979985
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for doing this!

The one overall thing I notice is that there's getting to be a lot of duplication among all the `1.x.nix` and `1.x-bin.nix` files. For example, this PR marks the 6th time that the `meta` and maintainers list is duplicated. Maybe it's time soon to break common stuff into a `common.nix` file?
