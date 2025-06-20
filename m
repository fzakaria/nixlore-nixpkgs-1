From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/system-path: add overrides
Date: Fri, 20 Jun 2025 04:30:26 +0000
Message-ID: <415090.c2989762794@nixpkgs.nixlore.dev>
In-Reply-To: <415090@nixpkgs.nixlore.dev>
References: <415090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415090#issuecomment-2989762794
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Honestly this just feels wrong? Maybe we should just default priority to 0, and disallow collisions? At least that way the end users will hopefully be forced to choose.

Yes, but that would cause a lot of breakage. And I'm not familiar enough with the **entirety** of nixpkgs to check for every breakage and fix it treewide.
