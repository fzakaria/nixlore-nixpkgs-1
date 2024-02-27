From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dc3dd: remove darwin support
Date: Tue, 27 Feb 2024 21:19:52 +0000
Message-ID: <289780.r1904827794@nixpkgs.nixlore.dev>
In-Reply-To: <289780@nixpkgs.nixlore.dev>
References: <289780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289780#pullrequestreview-1904827794
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

this patch patches the autotools but `autoreconfHook` is not used to rebuild the configure scripts so it seems to effectively do nothing.

the configure flags should be deleted.

darwin doesn't build.
