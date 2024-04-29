From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add a gdb wrapper capable of lazy loading pwndbg's gdbinit.py
Date: Mon, 29 Apr 2024 05:22:38 +0000
Message-ID: <307609.c2081909576@nixpkgs.nixlore.dev>
In-Reply-To: <307609@nixpkgs.nixlore.dev>
References: <307609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307609#issuecomment-2081909576
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the standard is usually to have a gdb.withPlugins wrapper. But potentially the gdb ecosystem is not big enough for that.
