From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitSetupHook: init
Date: Tue, 13 May 2025 01:13:47 +0000
Message-ID: <402320.c2874724520@nixpkgs.nixlore.dev>
In-Reply-To: <402320@nixpkgs.nixlore.dev>
References: <402320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402320#issuecomment-2874724520
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This feels like bikeshedding. Sure, they're not directly relevant, but reverting the changes would be wasting time and it would take even more time and reviewer/maintainer bandwidth to make the changes in another PR. Practically speaking, they're fine to stay in IMO. We are trying to maintain a complex and heavily used package ecosystem here, not be the perfect software development model. Just my two cents. Feel free to ignore.
