From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atuin: 18.3.0 -> 18.4.0
Date: Mon, 30 Dec 2024 14:22:35 +0000
Message-ID: <368682.c2565546775@nixpkgs.nixlore.dev>
In-Reply-To: <368682@nixpkgs.nixlore.dev>
References: <368682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368682#issuecomment-2565546775
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@poopsicles and @nadir-ishiguro in the case of this package there is only one hash for all platforms. Therefore you don't need to generate a macOS specific hash. Doing the trust on first use removing of the hash and building to get the hashes should work for all platforms.
