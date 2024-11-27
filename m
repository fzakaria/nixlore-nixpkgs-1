From: "Ben9986" <Ben9986@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] convfont: 1.0 -> 1.2
Date: Wed, 27 Nov 2024 22:32:23 +0000
Message-ID: <359462.c2504914467@nixpkgs.nixlore.dev>
In-Reply-To: <359462@nixpkgs.nixlore.dev>
References: <359462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359462#issuecomment-2504914467
X-GitHub-Login: Ben9986
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If there is no upstream license it should be set to unfree. [link](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes)

> `meta.license` must be set and match the upstream license.
> If there is no upstream license, meta.license should default to lib.licenses.unfree
