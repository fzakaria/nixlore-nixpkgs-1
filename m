From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust Rover cannot find `libjvm.so`
Date: Tue, 29 Oct 2024 22:35:03 +0000
Message-ID: <351524.c2445450395@nixpkgs.nixlore.dev>
In-Reply-To: <351524@nixpkgs.nixlore.dev>
References: <351524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351524#issuecomment-2445450395
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cannot reproduce on the latest master commit, ran with `nix run github:NixOS/nixpkgs#jetbrains.rust-rover` and it works fine (at least, the IDE opens, I didn't test beyond that).

Could you test with a more updated version of Nixpkgs and let us know if this is still an issue? Preferrably, providing an exact commit and exact steps to reproduce would be appreciated.
