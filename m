From: "weiren2" <weiren2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ffmpeg tests fail with gcc.arch set
Date: Mon, 05 Jan 2026 02:03:35 +0000
Message-ID: <398625.c3708694409@nixpkgs.nixlore.dev>
In-Reply-To: <398625@nixpkgs.nixlore.dev>
References: <398625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398625#issuecomment-3708694409
X-GitHub-Login: weiren2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might be related to a recent GCC bug (https://gcc.gnu.org/bugzilla/show_bug.cgi?id=121256) that has been fixed.

I ran into the same issue last month with `gcc.arch` set to `znver3` (iirc it was compiling with GCC 14.2.0), but with the recent GCC 15 update it seems I can build ffmpeg without bypassing these tests in my overlay.
