From: "Ch1keen" <Ch1keen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ronin: 2.0.5 -> 2.1.0
Date: Mon, 13 Jan 2025 12:54:31 +0000
Message-ID: <371132.c2587030976@nixpkgs.nixlore.dev>
In-Reply-To: <371132@nixpkgs.nixlore.dev>
References: <371132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371132#issuecomment-2587030976
X-GitHub-Login: Ch1keen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your review. I ended up with adding a line of `version`.

The ronin package was successfully built using `nix-shell -I nixpkgs=. -p ronin --pure`.
