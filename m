From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README.md: Clarify versioning on projects lacking proper releases
Date: Mon, 26 Aug 2024 09:14:36 +0000
Message-ID: <280312.c2309738809@nixpkgs.nixlore.dev>
In-Reply-To: <280312@nixpkgs.nixlore.dev>
References: <280312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280312#issuecomment-2309738809
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like that we finally have a documented preferences for this case!

It does look rather weird for resources that we don't expect to ever get version numbers, not now but also never in the future. Would it be problematic to allow dropping the `0-unstable-` in that case? or allow a different prefix like `untagged-`?
