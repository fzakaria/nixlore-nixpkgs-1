From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: cleanup; move packages to `pkgs/by-name`; format via `nixfmt-rfc-style`
Date: Mon, 08 Jul 2024 13:48:15 +0000
Message-ID: <325128.c2214128153@nixpkgs.nixlore.dev>
In-Reply-To: <325128@nixpkgs.nixlore.dev>
References: <325128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325128#issuecomment-2214128153
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When we don't have consensus

https://github.com/NixOS/rfcs/pull/140 (by-name structure) and https://github.com/NixOS/rfcs/pull/166 (nixfmt-rfc-style) getting merged represents net community consensus. There is nothing to tread lightly here about, as this follows the guidelines/plans/whatever as written in this very repo. `@emilazy` quoted the relevant guideline for the former; for the latter, we already have CI enforcing the formatter on certain paths:

https://github.com/nixos/nixpkgs/blob/d14441cfe1bba01699cd614d6ef82cf6bc6aac22/.github/workflows/check-nix-format.yml#L37-L56

So I'm not sure why you think there is a lack of consensus here.
