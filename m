From: "felixzieger" <felixzieger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scooter: init at 0.1.1
Date: Wed, 12 Feb 2025 14:17:38 +0000
Message-ID: <356310.c2653842196@nixpkgs.nixlore.dev>
In-Reply-To: <356310@nixpkgs.nixlore.dev>
References: <356310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356310#issuecomment-2653842196
X-GitHub-Login: felixzieger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to reproduce it on one of my hosts, but I do not understand [buildRustPackage](https://ryantm.github.io/nixpkgs/languages-frameworks/rust/#running-package-tests) well enough to figure out what is going on.

I found an option to disable the failing test. I am in favor of going with this for now and opened a PR for this here: https://github.com/NixOS/nixpkgs/pull/381471
