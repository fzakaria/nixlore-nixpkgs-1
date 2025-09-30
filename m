From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module Request: nixos/services/deskflow
Date: Tue, 30 Sep 2025 23:21:50 +0000
Message-ID: <413345.c3354097111@nixpkgs.nixlore.dev>
In-Reply-To: <413345@nixpkgs.nixlore.dev>
References: <413345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413345#issuecomment-3354097111
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although, IMHO, this should really be implemented in a common base, then shared as a system-level service and home-manager service. Bearing in mind `libei` needs a XDG portal to function correctly; I'm not even sure Deskflow would work on NixOS at system-level.
