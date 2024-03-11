From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkDerivation's `finalAttrs.doCheck` is incorrect when cross compiling
Date: Mon, 11 Mar 2024 11:15:22 +0000
Message-ID: <294890.c1988197871@nixpkgs.nixlore.dev>
In-Reply-To: <294890@nixpkgs.nixlore.dev>
References: <294890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294890#issuecomment-1988197871
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has come up before, e.g.
- https://github.com/NixOS/nixpkgs/pull/271241

So it has a solution, although it's not great:
- https://github.com/NixOS/nixpkgs/issues/272978

Just to address the title, the behavior is correct in the sense of them being the final attributes _passed to `mkDerivation`_ which is not what you need.
