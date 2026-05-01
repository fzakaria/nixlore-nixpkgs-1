From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ffmpeg tests fail with gcc.arch set
Date: Fri, 01 May 2026 11:51:12 +0000
Message-ID: <398625.c4359142942@nixpkgs.nixlore.dev>
In-Reply-To: <398625@nixpkgs.nixlore.dev>
References: <398625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398625#issuecomment-4359142942
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So another possible workaround might be `ffmpeg.override { stdenv = gcc15Stdenv; }` or something similar, even if you need to stay on nixpkgs 25.11 so far.
