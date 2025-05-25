From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] nixos/auto-upgrade: introduce the concept of desync, for often-failing packages
Date: Sun, 25 May 2025 16:16:56 +0000
Message-ID: <385143.c2907922421@nixpkgs.nixlore.dev>
In-Reply-To: <385143@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143#issuecomment-2907922421
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm going to be honest here, I don't want this in nixpkgs. The implementation looks _okay_, but I really don't think this is something we should be shipping _no matter the implementation quality_. It's giving people a nudge in a very wrong direction, and it's going to massively complicate user support going forward. I see the value of this for people that can handle it with due care, but those people are in the extreme minority of our users.
