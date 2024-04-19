From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove licenses.gpl2
Date: Fri, 19 Apr 2024 08:12:09 +0000
Message-ID: <305036.c2066061426@nixpkgs.nixlore.dev>
In-Reply-To: <305036@nixpkgs.nixlore.dev>
References: <305036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305036#issuecomment-2066061426
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no `GPL-2.0` anymore, it has been deprecated. See https://spdx.org/licenses/. Any usage of `GPL-2.0` should be mapped to `GPL-2.0-only`.
