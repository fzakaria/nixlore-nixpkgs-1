From: "ElnuDev" <ElnuDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: PureRef
Date: Sun, 20 Oct 2024 20:34:07 +0000
Message-ID: <349517.c2425209278@nixpkgs.nixlore.dev>
In-Reply-To: <349517@nixpkgs.nixlore.dev>
References: <349517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349517#issuecomment-2425209278
X-GitHub-Login: ElnuDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting very frustrated with the way pureref distributes their software. If I remember correctly, a while back they broke the derivation by changing the binary without a version update, now this. I'm honestly tempted just to contact them at this point, if they're specifically blocking out requests from cURL then perhaps they're under the impression that nixpkgs traffic is bots/malicious. Their download key system is annoying as hell to begin with.

@jackwilsdon I'll try to get together a PR that clears the UA post later today or tomorrow. Maybe to future-proof it we should just put in a Chrome one just to play it safe.
