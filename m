From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] soularr: init at 0-unstable-2025-04-14
Date: Thu, 21 Aug 2025 07:32:52 +0000
Message-ID: <399031.c3209357831@nixpkgs.nixlore.dev>
In-Reply-To: <399031@nixpkgs.nixlore.dev>
References: <399031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399031#issuecomment-3209357831
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I should have asked if you intended to do a nixos modules for it

I *could*, but I'm not sure how useful it'd be

Since the config file stores sensitive tokens with no way to import them from a separate file for example (i.e., with agenix or sops-nix), it'd probably just be a glorified wrapper in the `$PATH`
