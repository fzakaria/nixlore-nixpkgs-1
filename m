From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ccusage: init at 15.2.0
Date: Sun, 22 Jun 2025 20:50:50 +0000
Message-ID: <418299.c2994443338@nixpkgs.nixlore.dev>
In-Reply-To: <418299@nixpkgs.nixlore.dev>
References: <418299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418299#issuecomment-2994443338
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Further investigation looks like:

when I do `nix-review pr 418299` first time it bombs with ccusage hash mismatch, if I manually run `nix-build -A ccusage` the derivation goes into my `/nix/store`, then if I exit and rerun `nix-review pr 418299` I get a clean build... 

Definitely a me problem lol...  Even though I've been using Nix for a year, I'm still learning it :fast_forward:
