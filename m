From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitnuro: fails to run on NixOS 23.11
Date: Wed, 03 Jan 2024 23:50:57 +0000
Message-ID: <278507.c1876122169@nixpkgs.nixlore.dev>
In-Reply-To: <278507@nixpkgs.nixlore.dev>
References: <278507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278507#issuecomment-1876122169
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know much about this package, since I only touched it in a treewide PR, but the logs seems to indicate that it's missing `libGL.so.1`. There's an open PR #278514 that seems to resolve that issue.

Edit: looking at the timing, this PR came out about an hour after this issue, maybe as a response?
