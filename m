From: "mpscholten" <mpscholten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Implement new haskell-updates workflow
Date: Thu, 12 Dec 2024 13:24:05 +0000
Message-ID: <361143.c2538910669@nixpkgs.nixlore.dev>
In-Reply-To: <361143@nixpkgs.nixlore.dev>
References: <361143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361143#issuecomment-2538910669
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the other thread you suggested getting rid of shellsheck:

> Clamp down on the use of writeShellApplication in nixpkgs. Executing shellcheck can be done in passthru.tests for nixpkgs, so I don't really see why it needs to be used in this way, it currently is. Even without the unfortunate situation with haskell-updates, this would reduce rebuild time for a lot of packages probably.

Given `this would reduce rebuild time for a lot of packages probably`, why was this idea discarded?
