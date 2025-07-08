From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bosh-cli: reference casual openssh
Date: Tue, 08 Jul 2025 17:55:56 +0000
Message-ID: <423021.c3049826903@nixpkgs.nixlore.dev>
In-Reply-To: <423021@nixpkgs.nixlore.dev>
References: <423021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423021#issuecomment-3049826903
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Though I do think this sounds broadly sensible. Normal caveats around potential breakage of overridden packages. The openssh tests will obviously never get run against this overridden openssh, so you'd have trouble detecting it being broken unless you e.g. made `bosh-cli`'s `passthru.tests` reference the overridden openssh's `.tests.openssh`.
