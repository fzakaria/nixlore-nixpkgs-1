From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: patch code-cursor to remove double window header
Date: Sat, 04 Jan 2025 02:07:44 +0000
Message-ID: <348282.c2570005303@nixpkgs.nixlore.dev>
In-Reply-To: <348282@nixpkgs.nixlore.dev>
References: <348282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348282#issuecomment-2570005303
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC, `src` gives you a read-only squashfs (as per the AppImage spec). Perhaps you could unpack it, alter the one file, and build a new squashfs.

I'm concerned about what happens if this fix then breaks, say, KDE or XFCE? That's why I believe it should be an upstream fix from the Cursor team. (If they were shipping open source it would be a different story -- the community could supply the patch.)
