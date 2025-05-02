From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sbcl: 2.5.2 -> 2.5.4
Date: Fri, 02 May 2025 18:57:48 +0000
Message-ID: <394767.c2847891372@nixpkgs.nixlore.dev>
In-Reply-To: <394767@nixpkgs.nixlore.dev>
References: <394767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394767#issuecomment-2847891372
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, like we drop old GCC versions… oh wait (we keep some EOL ones for a long time until the more picky rev-deps are all upgraded or dropped). I think it's cost-benefit all the way down, with a bit of «do old versions tend to accumulate severe vulnerabilities»
