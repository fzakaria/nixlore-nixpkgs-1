From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: parabolic: desktop file doesn't use wrapped executable
Date: Fri, 16 May 2025 00:20:57 +0000
Message-ID: <406983.c2885328807@nixpkgs.nixlore.dev>
In-Reply-To: <406983@nixpkgs.nixlore.dev>
References: <406983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406983#issuecomment-2885328807
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I submitted a patch that solves this by patching the source file to just point to `$out/bin` for both the dbus service file and desktop file. This PR can be seen [here](https://github.com/NixOS/nixpkgs/pull/407480) (which also includes updating parabolic since this is a very funky package whose Qt6 version I have yet to figure out).
