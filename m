From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-instrumentation: use full path to env
Date: Tue, 19 Mar 2024 11:17:59 +0000
Message-ID: <293271.c2006906312@nixpkgs.nixlore.dev>
In-Reply-To: <293271@nixpkgs.nixlore.dev>
References: <293271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293271#issuecomment-2006906312
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @nikstur any nixos installation is going to have /usr/bin/env, isn't it? The fact that it's on a separate partition doesn't matter.

Not necessarily. When you put the Nix store on /usr (and then bind mount it to /nix/store), you wouldn't really have /usr/bin/env. Admittedly, this is about appliance images but I think there's enough people that use that in the NixOS world nowadays.
