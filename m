From: "rkjnsn" <rkjnsn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ffmpeg tests fail with gcc.arch set
Date: Fri, 01 May 2026 10:15:21 +0000
Message-ID: <398625.c4358849525@nixpkgs.nixlore.dev>
In-Reply-To: <398625@nixpkgs.nixlore.dev>
References: <398625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398625#issuecomment-4358849525
X-GitHub-Login: rkjnsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm that applying the [gcc-14 patch](https://gcc.gnu.org/cgit/gcc/patch/?id=97ec33fed5caa8b64ae054b5bb8b122acb390124) from https://gcc.gnu.org/bugzilla/show_bug.cgi?id=121256 fixes it for me on stable 25.11.
