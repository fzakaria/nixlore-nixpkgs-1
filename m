From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release: build insecure packages
Date: Sat, 26 Oct 2024 14:22:05 +0000
Message-ID: <351429.c2439600414@nixpkgs.nixlore.dev>
In-Reply-To: <351429@nixpkgs.nixlore.dev>
References: <351429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351429#issuecomment-2439600414
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, the CPU resources are actively then spent in other places so for the overall community those cycles are spend over and over in the various places so that's both economically and ecologically worse. 

The systematic security posture that you're referencing is misguided IMHO as it fails to meet the user's needs. We delivered a stable distribution, e.g. 24.05 that contains package X and now it doesn't anymore. Among a number of other reasons, we should give people a chance to move off a broken thing onto a not-broken thing and just denying access to the broken thing doesn't help. It basically makes people spend more time maintaining the broken thing and not spend their time on moving to the not broken thing.
