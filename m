From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zen-browser: init at 1.0.1-a.22
Date: Sat, 30 Nov 2024 15:31:20 +0000
Message-ID: <347222.c2509009154@nixpkgs.nixlore.dev>
In-Reply-To: <347222@nixpkgs.nixlore.dev>
References: <347222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347222#issuecomment-2509009154
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I mean that is still a big issue, Should we mention it to them through a GitHub issue and link back to here?
> 
> I'd say yeah, considering the bad security implications of knowingly going back to a version of Firefox with known major CVEs.

After further looking into surfer.json file, There is no issues here what so ever in latest zen browser as [firefox was updated 133.0 from 132.0.2](https://github.com/zen-browser/desktop/blob/0fbd579cbb80fa8fe2c23a4d5c378be906f68c37/surfer.json#L8) which is the latest version, so I see no security problems. If you could clarify on the term `Zen Browser v1.0.1-a.22 actually rolls back to v1.0.1-a.19` @winterqt that would be great.
