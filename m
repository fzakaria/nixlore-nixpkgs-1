From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unibear: init at 0.4.2
Date: Mon, 02 Jun 2025 13:13:36 +0000
Message-ID: <413207.c2930656043@nixpkgs.nixlore.dev>
In-Reply-To: <413207@nixpkgs.nixlore.dev>
References: <413207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413207#issuecomment-2930656043
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I actually tried running unibear and got the standard prebuilt binary error message:
> 
> > Could not start dynamically linked executable: result/bin/unibear
> > NixOS cannot run dynamically linked executables intended for generic
> > linux environments out of the box. For more information, see:
> > https://nix.dev/permalink/stub-ld
> 
> So there needs to be done more.

Are you using an apple device? On linux it works without any mods. But I can also try to run autpatch.
