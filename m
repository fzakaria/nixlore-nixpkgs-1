From: "caryoscelus" <caryoscelus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cataclysm-dda-git: remove incompatible patches, bump git
Date: Tue, 30 Jul 2024 20:14:00 +0000
Message-ID: <330693.c2259131997@nixpkgs.nixlore.dev>
In-Reply-To: <330693@nixpkgs.nixlore.dev>
References: <330693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330693#issuecomment-2259131997
X-GitHub-Login: caryoscelus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rardiol @DeeUnderscore would you say it would make sense for Bright Nights fork package to be included (lets say as bn.nix and bn-git.nix) in the same directory or keep them separate? so far it seems the only compilation change required (besides different source) `-Wno-ignored-attributes` flag
