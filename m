From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mstflint: 4.17 -> 4.26
Date: Sat, 11 Nov 2023 09:52:49 +0000
Message-ID: <263149.c1806768457@nixpkgs.nixlore.dev>
In-Reply-To: <263149@nixpkgs.nixlore.dev>
References: <263149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263149#issuecomment-1806768457
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added a default action for cross-compilation in the prePatch phase to fix this. For reference, see https://www.gnu.org/software/autoconf/manual/autoconf-2.67/html_node/Runtime.html.

I'll discuss this upstream for the next release.
