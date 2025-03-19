From: "charlieegan3" <charlieegan3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/navidrome: Add environmentFile config option
Date: Wed, 19 Mar 2025 09:53:32 +0000
Message-ID: <389471.c2735980226@nixpkgs.nixlore.dev>
In-Reply-To: <389471@nixpkgs.nixlore.dev>
References: <389471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389471#issuecomment-2735980226
X-GitHub-Login: charlieegan3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I've tested this on my server and I can see the env vars set under /proc for my navidrome server. I was also able to configure last.fm so I think we're good.

I have updated the option to use `"` instead.
