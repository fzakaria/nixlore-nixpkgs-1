From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nyxt: 3.11.6 -> 3.11.7
Date: Sun, 02 Jun 2024 19:23:41 +0000
Message-ID: <316427.c2143994299@nixpkgs.nixlore.dev>
In-Reply-To: <316427@nixpkgs.nixlore.dev>
References: <316427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316427#issuecomment-2143994299
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm - here's a refactor idea. Maybe we should move nyxt out of packages.nix. It doesn't fit anymore - it was removed from quicklisp and is now being developed at a faster phase using tip of trunk libraries. But there's no `buildLispApplication` right now. It makes buildScript awkward (also in stumpwm).
