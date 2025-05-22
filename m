From: "philmichel" <philmichel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/incus: add AppArmor rules
Date: Thu, 22 May 2025 02:31:49 +0000
Message-ID: <386060.c2899725960@nixpkgs.nixlore.dev>
In-Reply-To: <386060@nixpkgs.nixlore.dev>
References: <386060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386060#issuecomment-2899725960
X-GitHub-Login: philmichel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to add (very suboptimal, I know):

`security.apparmor.policies."incusd".state = lib.mkForce "disable";`

to my config. Hoping someone else understands AppArmor well enough to implement a proper upstream fix.
