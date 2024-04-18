From: "AnyTimeTraveler" <AnyTimeTraveler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aphorme: init at 0.1.19
Date: Thu, 18 Apr 2024 15:24:35 +0000
Message-ID: <304603.c2064222942@nixpkgs.nixlore.dev>
In-Reply-To: <304603@nixpkgs.nixlore.dev>
References: <304603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304603#issuecomment-2064222942
X-GitHub-Login: AnyTimeTraveler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you explain why you used your fork instead of the original one?

The original creator changed the app version in the `Cargo.toml` to `0.1.19` and then pushed that change without rebuilding the corresponding `Cargo.lock`. Nix-build complained about the dirty `Cargo.lock` and refused to build.
[The release I made to my fork](https://github.com/AnyTimeTraveler/aphorme_launcher/releases/tag/v0.1.19) only adds [one commit](https://github.com/Iaphetes/aphorme_launcher/commit/9e1ce6cedde78596163d06dd346735429ff70202), which updates the `Cargo.lock`.
