From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scx.full: 1.0.8 -> 1.0.9
Date: Wed, 12 Feb 2025 16:52:00 +0000
Message-ID: <381138.c2654307018@nixpkgs.nixlore.dev>
In-Reply-To: <381138@nixpkgs.nixlore.dev>
References: <381138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381138#issuecomment-2654307018
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was assuming that there was some form of upstream support for `aarch64-linux`. 

In that case, it might be better to mark it as `broken` for the time being and maybe reconsider this in the future if upstream support for `aarch64-linux` improves and `scx` builds reliably in new releases.

Considering how relatively new `scx` is, it shouldn't affect too much people and it's probably better to be warned about `scx` being broken on `aarch64-linux` rather to have it randomly break when updating NixOS. And as you said, there is also the resource saving from Hydra if `scx` is broken.
