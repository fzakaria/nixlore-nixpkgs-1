From: "samvv" <samvv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: more Bazel versions
Date: Tue, 03 Sep 2024 12:59:28 +0000
Message-ID: <339241.c2326463727@nixpkgs.nixlore.dev>
In-Reply-To: <339241@nixpkgs.nixlore.dev>
References: <339241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339241#issuecomment-2326463727
X-GitHub-Login: samvv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One question that arises is how to do version numbers. Right now the `bazel` package is suffixed with an underscore and the major version number, while `python` seems to be using **no** underscores.

For full version numbers, `python` omits the `.` and the patch number in the version number, but this means that version `1.11` and version `11.1` will collide. Personally, I think it's much safer to make the `.` explicit. Maybe something like `bazel_7_2_1`, and while at it, why not a more standard `bazel-7-2-1`?

Thoughts?
