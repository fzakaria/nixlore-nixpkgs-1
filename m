From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] folly: split outputs to reduce closure sizes w/ cmake fixup
Date: Fri, 05 Jan 2024 05:58:46 +0000
Message-ID: <278643.c1878167246@nixpkgs.nixlore.dev>
In-Reply-To: <278643@nixpkgs.nixlore.dev>
References: <278643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278643#issuecomment-1878167246
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dcecile @andrewhamon @aaronjheng This is ready for review. I don't know much about `folly` at all; I am just a downstream user of `watchman` trying to fix my own complaint:
- https://github.com/NixOS/nixpkgs/issues/248660

I have pinged some people who have recently contributed watchman and/or folly. Sorry about the multiple force pushes as I struggled to fix the cmake issues, but I believe it is finally resolved!
