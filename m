From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: 2.18 -> 2.22
Date: Thu, 30 May 2024 14:49:45 +0000
Message-ID: <315262.c2139783808@nixpkgs.nixlore.dev>
In-Reply-To: <315262@nixpkgs.nixlore.dev>
References: <315262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315262#issuecomment-2139783808
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It might not be realistic to make the maintainers of the Nix package responsible for every breakage in a dependent package. E.g. in the case of `devenv` breaking because of a patch that no longer applies, I feel that's really the responsibility of the `devenv` package maintainer.

My suggestion is to keep a list of consumers to ping, when upgrading the nix package manager. I for instance often use these notifications to know when I have to re-check my own packages that have tight coupling with nix as a build dependency i.e. nix-eval-jobs and harmonia.
@domenkozar and @oxalica should be probably also on this list.
