From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nix-format-unstable build can fail on GH checks
Date: Wed, 03 Apr 2024 16:25:01 +0000
Message-ID: <301268.c2035048822@nixpkgs.nixlore.dev>
In-Reply-To: <301268@nixpkgs.nixlore.dev>
References: <301268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301268#issuecomment-2035048822
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's start by pinning some commit from nixos-unstable? This suggests some further optimizations, like getting nixfmt into the github runners' own hot cache?
