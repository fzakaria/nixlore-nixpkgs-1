From: "mitchmindtree" <mitchmindtree@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: puredata: fails to launch on aarch64-linux - segmentation fault in TCL/TK code
Date: Thu, 17 Apr 2025 18:28:47 +0000
Message-ID: <399533.c2813732833@nixpkgs.nixlore.dev>
In-Reply-To: <399533@nixpkgs.nixlore.dev>
References: <399533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399533#issuecomment-2813732833
X-GitHub-Login: mitchmindtree
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this issue might be related:
- https://github.com/pure-data/pure-data/issues/2274

I'll have a go at trying the linked patch that supposedly closed the issue:
- https://github.com/pure-data/pure-data/commit/c8376262caa462444aaccbd09d648d440e17ba6f
