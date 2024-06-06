From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pkgsLinux: set crossSystem instead of localSystem
Date: Thu, 06 Jun 2024 16:09:03 +0000
Message-ID: <317651.c2152902408@nixpkgs.nixlore.dev>
In-Reply-To: <317651@nixpkgs.nixlore.dev>
References: <317651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317651#issuecomment-2152902408
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd previously asked the infra team to provide a Linux builder, but they were concerned about a deadlock issue. I've now opened an issue with alternatives that avoid the problem (and it's also actually properly visible, unlike chat in Matrix).
- https://github.com/NixOS/infra/issues/439
