From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inter-alia: init at 0-unstable-2024-01-12
Date: Sat, 26 Apr 2025 13:07:55 +0000
Message-ID: <396746.c2832147690@nixpkgs.nixlore.dev>
In-Reply-To: <396746@nixpkgs.nixlore.dev>
References: <396746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396746#issuecomment-2832147690
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you verify this actually works if being used when adding to `fonts.packages`?

I took a peek at some other packages referenced in `config/fonts/packages.nix`, and the first few I checked do put things in `$out/share/fonts[/...]`, not just `$out`... 

Might make sense to be consistent with this.
