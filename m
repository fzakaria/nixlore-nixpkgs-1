From: "voidcontext" <voidcontext@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: use makeBinaryWrapper to wrap kitty executable
Date: Tue, 05 Nov 2024 22:48:24 +0000
Message-ID: <352795.c2458298011@nixpkgs.nixlore.dev>
In-Reply-To: <352795@nixpkgs.nixlore.dev>
References: <352795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352795#issuecomment-2458298011
X-GitHub-Login: voidcontext
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm, this patch solves the issue of running kitty ("the application finder does not have permission to open (null)") on 15.1 Sequoia and `x86_64-darwin`. Thanks for the fix!
