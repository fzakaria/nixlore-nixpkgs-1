From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [Backport release-23.11] appflowy: 0.3.8. -> 0.5.4
Date: Sun, 14 Apr 2024 01:31:31 +0000
Message-ID: <303905.c2053838841@nixpkgs.nixlore.dev>
In-Reply-To: <303905@nixpkgs.nixlore.dev>
References: <303905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303905#issuecomment-2053838841
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Firstly when we need to backport multiple bumps, the normal thing to do is cherry-pick each intervening bump commit separately.

Secondly, if you backport any old bump to the stable branch, there's no point in having a stable branch. If a user wants to use one package from unstable, there are mechanisms in Nix that allow that quite easily.
