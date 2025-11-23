From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazaar: init at 0.5.10
Date: Sun, 23 Nov 2025 16:57:17 +0000
Message-ID: <415884.c3568151089@nixpkgs.nixlore.dev>
In-Reply-To: <415884@nixpkgs.nixlore.dev>
References: <415884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415884#issuecomment-3568151089
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtomvan 

We also need to remove the now duplicated patches since they're handled in the `libglycin` derivation. We should also double back to the question of running bazaar as a service which will likely need a `services` option, but that can be handled in a later PR since Bazaar now runs ootb.
