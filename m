From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CPEs in package metadata for better vulnerability tracking
Date: Wed, 06 Nov 2024 13:25:39 +0000
Message-ID: <354012.c2459748135@nixpkgs.nixlore.dev>
In-Reply-To: <354012@nixpkgs.nixlore.dev>
References: <354012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354012#issuecomment-2459748135
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1 on Option 2, -1 on Option 1.

I wonder if Option 2 should not be given more thought so that actually we have another data structure that is not called a CPE but something different and that synthesize a dumber CPE but in the future, may synthesize something richer for more advanced tools in the ecosystem.

paging @fricklerhandwerk who PM the security tracker.
