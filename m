From: "MostAwesomeDude" <MostAwesomeDude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Migrate python packages from nose to pynose
Date: Mon, 08 Jul 2024 16:41:13 +0000
Message-ID: <311054.c2214665302@nixpkgs.nixlore.dev>
In-Reply-To: <311054@nixpkgs.nixlore.dev>
References: <311054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311054#issuecomment-2214665302
X-GitHub-Login: MostAwesomeDude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In mdmintz/pynose#16 and mdmintz/pynose#26 it was revealed that `pynose` is not `licenses.mit` as announced. I think it should probably inherit the license from `nose`, which is currently `licenses.lgpl3`. If you'd like me to fix this, ping me and I'll send a PR referencing this issue.
