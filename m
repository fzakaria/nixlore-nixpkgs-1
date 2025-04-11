From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wxGTK depends on deprecated libsoup 2
Date: Fri, 11 Apr 2025 20:59:30 +0000
Message-ID: <369710.c2798001110@nixpkgs.nixlore.dev>
In-Reply-To: <369710@nixpkgs.nixlore.dev>
References: <369710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369710#issuecomment-2798001110
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/wxWidgets/wxWidgets/pull/23633
https://github.com/wxWidgets/wxWidgets/blob/v3.2.6/configure.in#L7535-L7556
The patch is at the very least included in wxwidgets 3.2.6 release which we currently have included in nixpkgs. Bumping the wegkitgtk dependency at this point is trivial.
