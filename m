From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crowdsec: Set tag version as expected by upstream
Date: Wed, 29 Jan 2025 14:45:35 +0000
Message-ID: <377593.c2621855567@nixpkgs.nixlore.dev>
In-Reply-To: <377593@nixpkgs.nixlore.dev>
References: <377593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377593#issuecomment-2621855567
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can the service change also be backported or would it introduce breaking changes?

I don't see any realistic way for it to be a breaking change (guess you'd need to rely on the package *not* containing a file?), happy to include it if that's not controversial.
