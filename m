From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ryujinx hangs intermittently during testing
Date: Wed, 10 Jul 2024 14:41:06 +0000
Message-ID: <325857.c2220702095@nixpkgs.nixlore.dev>
In-Reply-To: <325857@nixpkgs.nixlore.dev>
References: <325857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325857#issuecomment-2220702095
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What hardware is this on? I'm not able to reproduce on my desktop (Ryzen 9 5950X, 64GiB RAM) or laptop (i7-1065G7, 32GiB RAM) with nixpkgs 3796ea665daf13f065959db537388a8a1a1a85c1 after building several times.

We could disable tests but I'd prefer not to, since these sorts of things can uncover build issues
