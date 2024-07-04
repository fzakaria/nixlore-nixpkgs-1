From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {gcal,git-cola}: set meta.mainProgram
Date: Thu, 04 Jul 2024 15:11:53 +0000
Message-ID: <324569.c2209207080@nixpkgs.nixlore.dev>
In-Reply-To: <324569@nixpkgs.nixlore.dev>
References: <324569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324569#issuecomment-2209207080
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Aleksanaa This explains why wasn't merged... only approved. Also, we all tested with `nixpkgs-review` + `nix run`, riiiiight? ;-)

`nixpkgs-review` is not really useful for `meta` changes. Generally just doing eval (e.g.: `ofborg-eval`) is sufficient.
