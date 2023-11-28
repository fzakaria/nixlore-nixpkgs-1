From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.packagesFromDirectoryRecursive: init
Date: Tue, 28 Nov 2023 02:48:35 +0000
Message-ID: <270537.r1751776539@nixpkgs.nixlore.dev>
In-Reply-To: <270537@nixpkgs.nixlore.dev>
References: <270537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270537#pullrequestreview-1751776539
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you split out the documentation updates into a separate PR?

Regarding `packagesFromDirectory`, I'd rather make this be unified with `pkgs/by-name` than a separate convention. The 2-letter prefix of `pkgs/by-name` should definitely be optional, and the ability to use files or directories only could also be optional.
