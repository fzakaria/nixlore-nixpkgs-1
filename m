From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] c-blosc2: init at 2.13.2, python3Packages.blosc2: 2.3.2 -> 2.5.1
Date: Sat, 10 Feb 2024 12:09:36 +0000
Message-ID: <287081.c1936991238@nixpkgs.nixlore.dev>
In-Reply-To: <287081@nixpkgs.nixlore.dev>
References: <287081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287081#issuecomment-1936991238
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok I've gone with that approach, but FWIW it _also_ feels like a bit of a hack that doesn't serve much purpose but to placate the CI. And I'd much rather have a hacky CI than to fill nixpkgs with all these hacks that don't really add any value.
