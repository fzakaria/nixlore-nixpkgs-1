From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs fails with libgccjit.so: error invoking gcc driver
Date: Tue, 03 Dec 2024 19:04:33 +0000
Message-ID: <360412.c2515362926@nixpkgs.nixlore.dev>
In-Reply-To: <360412@nixpkgs.nixlore.dev>
References: <360412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360412#issuecomment-2515362926
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

edit: fixed links

This issue is introduced in this staging cycle: https://github.com/NixOS/nixpkgs/pull/354201.

The [commit](https://github.com/NixOS/nixpkgs/commit/3400d5e942d29a7382b40f43632c631df9de7d3d) before the merge of that PR does not have this issue while the merge [commit](https://github.com/NixOS/nixpkgs/commit/7f2d3d2febedabd8f5c9761373c99b9dcfa917e1) of that PR does have this issue.

CC darwin experts @reckenrode @emilazy
