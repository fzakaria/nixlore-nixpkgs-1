From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {ed,gzip,gawk,gnugrep}: Add bash to buildInputs
Date: Sat, 25 May 2024 22:27:12 +0000
Message-ID: <314660.c2131569619@nixpkgs.nixlore.dev>
In-Reply-To: <314660@nixpkgs.nixlore.dev>
References: <314660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314660#issuecomment-2131569619
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are modifying four different packages kept by different people.

Please, do one commit per package (no need for a new PR), so we can know what to bisect in a future bisection adventure.

P.S.: why the hell so many bootstrap packages has literally no maintainers?

We are [forcing new contributors to be maintainers of the leaf packages they want to add](
https://github.com/NixOS/nixpkgs/tree/master/pkgs#quick-start-to-adding-a-package), but for something literally fundamental as  the system bootstrap, maintainers list is empty?
