From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] remind: 05.00.01 -> 05.00.02
Date: Sat, 27 Jul 2024 18:57:54 +0000
Message-ID: <330300.c2254227937@nixpkgs.nixlore.dev>
In-Reply-To: <330300@nixpkgs.nixlore.dev>
References: <330300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330300#issuecomment-2254227937
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, @AndersonTorres, that's helpful. Although I was thinking about something more specific to nixpkgs.
If you or others feel strongly `withGui` should be renamed to `enableGui` in this PR I'll happily do so.
My preference is to use what the majority of packages are currently using, i.e. `withGui` and address renaming this kind of package option more consistently more wholly, i.e. treewide.

What do people think?
