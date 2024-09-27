From: "humemm" <humemm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] playwright-test 1.47.0 -> 1.47.2 plus update script
Date: Fri, 27 Sep 2024 18:37:38 +0000
Message-ID: <343383.c2379851865@nixpkgs.nixlore.dev>
In-Reply-To: <343383@nixpkgs.nixlore.dev>
References: <343383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343383#issuecomment-2379851865
X-GitHub-Login: humemm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually nixpkgs stuck on nix 2.18 because of regressions #343147 so it might be that update script wont work on nixpkgs-update CI, I don't know which version of nix it uses. Would be nice to replace `nix store --upack` with something that works on v2.18.

On that part I'm not sure I can be of much help. I'm not experienced with the internals of nix and have no idea what could be used as an alternative. Would probably be better to open a separate PR for that change.
