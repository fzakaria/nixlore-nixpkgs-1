From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pgadmin: don't assume creation of user
Date: Thu, 18 Jul 2024 03:29:14 +0000
Message-ID: <328042.r2184530652@nixpkgs.nixlore.dev>
In-Reply-To: <328042@nixpkgs.nixlore.dev>
References: <328042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328042#pullrequestreview-2184530652
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Couple notes:
* Please separate reformatting from any changes, and the format commit should get added to `.git-blame-ignore-revs`
* The removal of `with lib;` should be its own commit as well
* commit message / PR title should be in the format `nixos/pgadmin: <message>`
