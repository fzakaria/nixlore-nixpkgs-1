From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] k3s_1_32: init at 1.32.0+k3s1
Date: Mon, 13 Jan 2025 13:29:05 +0000
Message-ID: <373173.c2587108457@nixpkgs.nixlore.dev>
In-Reply-To: <373173@nixpkgs.nixlore.dev>
References: <373173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373173#issuecomment-2587108457
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for keeping K3s up to date.

- The [commit title convention](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#commit-conventions) is to remove `v` from version [when adding a package or upgrades].

- Bumping the default K3s package should be a different commit than adding a new version. It decouples rolling back an upgrade from adding a new package.
