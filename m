From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Remove long (18+ months) broken packages
Date: Thu, 09 May 2024 18:29:24 +0000
Message-ID: <310394.r2048573437@nixpkgs.nixlore.dev>
In-Reply-To: <310394@nixpkgs.nixlore.dev>
References: <310394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310394#pullrequestreview-2048573437
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When removing packages, please add a `throw` entry in `pkgs/top-level/aliases.nix` (or whichever top-level file corresponding to the package set)

edit: seems like this was already pointed out :sweat_smile:
