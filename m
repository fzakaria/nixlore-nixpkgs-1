From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pygame: mark as broken on darwin
Date: Sun, 20 Apr 2025 20:05:42 +0000
Message-ID: <399467.c2817319897@nixpkgs.nixlore.dev>
In-Reply-To: <399467@nixpkgs.nixlore.dev>
References: <399467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399467#issuecomment-2817319897
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> …I may have just told you the wrong thing. I thought it was having the same problem, since it was getting a segfault during the tests. However, according to Hydra, `pygame-ce` is failing that way on _every_ platform right now. So I'm no longer sure it's the same thing. Sorry for the confusion.

Yes, you want https://github.com/NixOS/nixpkgs/pull/400338/commits/1435e1ed87dafaac0a9fc832d03caf272a47eb7a from https://github.com/NixOS/nixpkgs/pull/400338 to unbrick pygame-ce. Try your darwin tests against that PR, see if that fixes it - it does fix linux platforms.
