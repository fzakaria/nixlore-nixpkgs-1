From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: i3lock{,-color}: fails to unlock with pam_warn
Date: Wed, 30 Apr 2025 18:44:09 +0000
Message-ID: <401891.c2842962525@nixpkgs.nixlore.dev>
In-Reply-To: <401891@nixpkgs.nixlore.dev>
References: <401891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401891#issuecomment-2842962525
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it a security issue to have those pam rules deployed by default on every machine if they are completely unused?

That it matter now? It's a theoretical risk against a very real issue. At least I would put the change behind a `system.stateVersion` gate and add a prominent warning in the next release notes.

Personally, I've been using i3lock for a decade and had no idea it required a special pam rule, nor that there was a NixOS module.
