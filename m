From: "nicomem" <nicomem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] authelia: 4.37.5 -> 4.38.9
Date: Mon, 17 Jun 2024 16:37:25 +0000
Message-ID: <299309.c2173861836@nixpkgs.nixlore.dev>
In-Reply-To: <299309@nixpkgs.nixlore.dev>
References: <299309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299309#issuecomment-2173861836
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes:
- Updated to 4.38.9
- Changed the pnpm version used from 8 to 9 (same as remote)

For the jwks, I currently do not have much time to experiment and try to find a solution.
And since this is not a blocking issue but more of a QoL improvement, this could be done in the future.
But if someone has a good and secure solution to set the jwks from the NixOS module config, I could add it to this PR.
