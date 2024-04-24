From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixVersions.nix_2_{3,20}: update patch versions
Date: Wed, 24 Apr 2024 12:35:22 +0000
Message-ID: <296709.c2074846004@nixpkgs.nixlore.dev>
In-Reply-To: <296709@nixpkgs.nixlore.dev>
References: <296709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296709#issuecomment-2074846004
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PerchunPak Nix 2.17 was dropped upstream. I'm inclined to throw it out of nixpkgs as well, but Nix 2.3 should stay here for a while.
Would you mind removing the Nix 2.17 part from your branch? The Nix 2.3 change looks OK and I'd merge it then (and backport it).
