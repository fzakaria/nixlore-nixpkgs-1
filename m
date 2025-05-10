From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antares: 0.7.29 -> 0.7.35
Date: Sat, 10 May 2025 06:58:00 +0000
Message-ID: <405372.c2868556768@nixpkgs.nixlore.dev>
In-Reply-To: <405372@nixpkgs.nixlore.dev>
References: <405372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405372#issuecomment-2868556768
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it is best to de-vendor this huge lock file patch. My suggestion would be to make a PR to antares for the same and use `https://github.com/antares-sql/antares/pull/<prno>.patch?full_index=1` and `fetchpatch2`

Sounds ok in principle. But we may should long-term think about having some place where we can store these forks in case contribute (accidentally) delete them.
