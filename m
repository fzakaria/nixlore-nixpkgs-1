From: "jackwilsdon" <jackwilsdon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: roon-server cannot be connected to, missing binaries
Date: Mon, 04 Mar 2024 17:00:45 +0000
Message-ID: <293282.c1977052898@nixpkgs.nixlore.dev>
In-Reply-To: <293282@nixpkgs.nixlore.dev>
References: <293282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293282#issuecomment-1977052898
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Packages on Nix don't usually have self-update enabled, as they won't be able to install themselves to the Nix store.

#292253 is already open to update `roon-server` to 2.0-1368.
