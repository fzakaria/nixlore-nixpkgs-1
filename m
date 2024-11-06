From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kernel 6.6.57+ io_uring stall ("yarn install takes indefinitely")
Date: Wed, 06 Nov 2024 16:37:12 +0000
Message-ID: <353709.c2460261996@nixpkgs.nixlore.dev>
In-Reply-To: <353709@nixpkgs.nixlore.dev>
References: <353709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353709#issuecomment-2460261996
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What irks me is that this issue mixes up apparent darwin sandboxing issues and linux kernel regressions into one, because they both block the build in a similiar fashion apparently.

Its not _darwin_ sandbox issues, but _linux_ and the linux kernel regression is the root cause. I closed the `nix` issues as soon as the root cause was known. If you read the comments it should become apparant, but I can add an "edit" to the original post for clarity
