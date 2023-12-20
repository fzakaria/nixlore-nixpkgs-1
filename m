From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove isNull where it decreases readability and code understanding
Date: Wed, 20 Dec 2023 03:15:18 +0000
Message-ID: <275548.c1863784741@nixpkgs.nixlore.dev>
In-Reply-To: <275548@nixpkgs.nixlore.dev>
References: <275548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275548#issuecomment-1863784741
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Out of all the bad code written in Nixpkgs, this is _very_ far down the list imo. I don't think it's worth doing this. Especially because people will just continue using it regardless. And while this _could_ be automated, it's absolutely not worth the trouble. So really, let's just not worry about this.
