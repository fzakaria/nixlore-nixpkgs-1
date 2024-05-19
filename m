From: "eliandoran" <eliandoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: fix builds on darwin due to missing `Security` framework
Date: Sun, 19 May 2024 12:04:39 +0000
Message-ID: <312871.c2119211641@nixpkgs.nixlore.dev>
In-Reply-To: <312871@nixpkgs.nixlore.dev>
References: <312871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312871#issuecomment-2119211641
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 312871` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- ntpd-rs
- ntpd-rs.man

  5 packages built:

- moonfire-nvr
- odin
- ols
- transmission-rss
- tuic
