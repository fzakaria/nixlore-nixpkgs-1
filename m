From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking Issue] Sunset scripted initrd and scripted networking
Date: Fri, 26 Jun 2026 07:33:46 +0000
Message-ID: <287308.c4807337490@nixpkgs.nixlore.dev>
In-Reply-To: <287308@nixpkgs.nixlore.dev>
References: <287308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287308#issuecomment-4807337490
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also: maybe not having an abstraction is absolutely fine. It does reduce a ton of work if deemed superfluous / a non-goal. It will hide our progress regarding being ready to get rid of scripted networking, though. My estimation is still that we'll need that time to move off it - it just won't be visible. Maybe we need more voices on this to make a decision.

@MarcelCoding any input from your side as you started the work on the ifstate module?
