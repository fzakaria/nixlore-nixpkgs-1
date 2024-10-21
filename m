From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] archi: bugfix - added missing glib
Date: Mon, 21 Oct 2024 14:32:17 +0000
Message-ID: <343300.c2426860751@nixpkgs.nixlore.dev>
In-Reply-To: <343300@nixpkgs.nixlore.dev>
References: <343300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343300#issuecomment-2426860751
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that's because the test doesn't build on darwin. I don't think it's useful to try and run the test on darwin, which is why I would just add it only when we're on linux. There are many other packages in nixpkgs that do this.
