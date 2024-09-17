From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshx: unstable-2023-11-23 -> 0.2.4
Date: Tue, 17 Sep 2024 20:55:52 +0000
Message-ID: <342406.c2356917570@nixpkgs.nixlore.dev>
In-Reply-To: <342406@nixpkgs.nixlore.dev>
References: <342406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342406#issuecomment-2356917570
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> cargoHash should be updated as well:

Looks like that `nix-update` didn't catch that.

> I'm not sure what you are using to generate your PR description, but it's broken on unstable versions =^.^'=

`nix-update` but `unstable-2023-11-23`doesn't match upstream's versioning schema.
