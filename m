From: "bnoordhuis" <bnoordhuis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libuv
Date: Wed, 04 Sep 2024 10:37:12 +0000
Message-ID: <338114.c2328525229@nixpkgs.nixlore.dev>
In-Reply-To: <338114@nixpkgs.nixlore.dev>
References: <338114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338114#issuecomment-2328525229
X-GitHub-Login: bnoordhuis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~@j0hax is it possible for you to post the output of `strace path/to/uv_run_tests_a fs_utime_round fs_utime_round` over at the libuv issue?~~ no longer necessary, tracked it down to a kernel bug
