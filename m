From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kitty: Failed to find executable TERMINFO
Date: Sun, 29 Jun 2025 18:02:07 +0000
Message-ID: <420903.c3016928312@nixpkgs.nixlore.dev>
In-Reply-To: <420903@nixpkgs.nixlore.dev>
References: <420903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420903#issuecomment-3016928312
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Side note: kitty also completely does not work when launched in a `nix-shell` (does not register any input) making testing basically impossible short of installing it on the system fully. That too is quite a serious (packaging) bug and does not help for debugging this particular issue...
