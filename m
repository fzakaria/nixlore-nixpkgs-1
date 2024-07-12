From: "vgvassilev" <vgvassilev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xeus-cling broken
Date: Fri, 12 Jul 2024 05:53:02 +0000
Message-ID: <306782.c2224781007@nixpkgs.nixlore.dev>
In-Reply-To: <306782@nixpkgs.nixlore.dev>
References: <306782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306782#issuecomment-2224781007
X-GitHub-Login: vgvassilev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was also looking at https://github.com/root-project/cling/commit/d73fdd2198e40f7978899277eee599392d393ea6, and wondering if that commit might improve matters. Any chance a new release of Cling might be coming soon that would include this?

I do not think this will help. 

I’d claim that the way the llvm package is built is incorrect for the static case. Rebuilding it is probably the right way to address this sets of issues not only for cling but other projects.
