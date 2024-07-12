From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] budgie{Packages,Plugins}: refactor & modernize
Date: Fri, 12 Jul 2024 01:42:43 +0000
Message-ID: <326366.c2224265109@nixpkgs.nixlore.dev>
In-Reply-To: <326366@nixpkgs.nixlore.dev>
References: <326366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326366#issuecomment-2224265109
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is ongoing https://github.com/NixOS/nixpkgs/pull/319659#issuecomment-2209447523 at the same time though, how do you think of by-name here?

I had actually seen this recently, but thought keeping some of the core packages like gnome-shell under that scope was intentional. If that's not the case and it's encouraged we move everything we can to by-name, then I would love to adopt that here.

CC @jtojnar for any clarification/guidance here
