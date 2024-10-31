From: "NightEule5" <NightEule5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust Rover cannot find `libjvm.so`
Date: Thu, 31 Oct 2024 21:51:57 +0000
Message-ID: <351524.c2450872523@nixpkgs.nixlore.dev>
In-Reply-To: <351524@nixpkgs.nixlore.dev>
References: <351524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351524#issuecomment-2450872523
X-GitHub-Login: NightEule5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Cannot reproduce on the latest master commit, ran with `nix run github:NixOS/nixpkgs#jetbrains.rust-rover` and it works fine (at least, the IDE opens, I didn't test beyond that).
> 
> Could you test with a more updated version of Nixpkgs and let us know if this is still an issue? Preferrably, providing an exact commit and exact steps to reproduce would be appreciated.

Well that's interesting. I ran the latest version with `nix run`, and it worked. When I tried running the version that was broken again, it works now too. I'll try updating my build to the newest version and clean old builds to see if that changes
