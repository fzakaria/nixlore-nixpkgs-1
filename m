From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pkgs.formats: Add HOCON format generator
Date: Sat, 13 Jan 2024 18:12:25 +0000
Message-ID: <280322.r1820079299@nixpkgs.nixlore.dev>
In-Reply-To: <280322@nixpkgs.nixlore.dev>
References: <280322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280322#pullrequestreview-1820079299
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This looks well thought out, follows an established implementation strategy (see libconfig), has tests, and the Nix code looks good to me.
Although I don't have the opportunity to dive into the intricacies of HOCON, to "definitively" claim that all the details are good, I am confident that this code is maintainable.

Reviewed-by: roberth <roberth@users.noreply.github.com>
