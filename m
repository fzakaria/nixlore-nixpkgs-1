From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/taler: init module
Date: Wed, 18 Sep 2024 18:18:50 +0000
Message-ID: <332699.c2359127400@nixpkgs.nixlore.dev>
In-Reply-To: <332699@nixpkgs.nixlore.dev>
References: <332699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332699#issuecomment-2359127400
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll keep the changes as separate commits and then merge them together when the commit history gets too long. Hopefully this makes reviewing easier.

One notable change here is the introduction of `mkTalerModule` to set up some common things between modules, which should reduce some redundancy and make the code easier to read.
