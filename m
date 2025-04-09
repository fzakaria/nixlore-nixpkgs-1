From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] readest: 0.9.30 -> 0.9.32
Date: Wed, 09 Apr 2025 10:21:05 +0000
Message-ID: <397109.c2789180186@nixpkgs.nixlore.dev>
In-Reply-To: <397109@nixpkgs.nixlore.dev>
References: <397109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397109#issuecomment-2789180186
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I see. I personally think a comment saying that you're updating the package is enough for maintainers to know not to merge, and for people subscribed to the PR to not be pinged too much. Even if we merged before updating in this case, it's not a big deal since the merged changes should be tested and good, and we can just make a follow-up PR.
