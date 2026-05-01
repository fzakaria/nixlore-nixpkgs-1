From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ffmpeg tests fail with gcc.arch set
Date: Fri, 01 May 2026 11:47:48 +0000
Message-ID: <398625.c4359132723@nixpkgs.nixlore.dev>
In-Reply-To: <398625@nixpkgs.nixlore.dev>
References: <398625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398625#issuecomment-4359132723
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On nixpkgs master we default to gcc 15.2 which does seem to contain patches from that ticket.  This version is also available on nixpkgs 25.11 but the default there is gcc 14.3 and no 14.x release contains that yet.  It is on gcc `releases/gcc-14` branch though, so if they make a 14.4, it should be there.
