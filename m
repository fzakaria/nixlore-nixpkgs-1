From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/trivial: update oldestSupportedRelease to 2505
Date: Thu, 17 Jul 2025 05:30:15 +0000
Message-ID: <421510.c3082591183@nixpkgs.nixlore.dev>
In-Reply-To: <421510@nixpkgs.nixlore.dev>
References: <421510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421510#issuecomment-3082591183
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not convinced that this technical approach of a "static attribute" is a good one.

You can compute the oldest supported release trivially by looking at the current date.  The schedule has been the same for several years and it's quite simple.  And you don't run the risk of accidentally using older nixpkgs with this outdated attribute.
