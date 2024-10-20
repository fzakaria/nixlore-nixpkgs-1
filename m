From: "paperdigits" <paperdigits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vkdt: 0.7.0 -> 0.9.0
Date: Sun, 20 Oct 2024 17:39:18 +0000
Message-ID: <349979.c2425146724@nixpkgs.nixlore.dev>
In-Reply-To: <349979@nixpkgs.nixlore.dev>
References: <349979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349979#issuecomment-2425146724
X-GitHub-Login: paperdigits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hey, amazing! thank you for taking the time to do this.

> Both binaries start, but I ran into issues getting the GUI to work under wayland. Reported upstream at [hanatos/vkdt#142](https://github.com/hanatos/vkdt/issues/142)

When you say "both binaries start" do you mean `vkdt` and `vkdt-cli`? We used to get several binaries, one of them was `vkdt-wayland` (for wayalnd) and `vkdt` (for xorg). Not sure why the `vkdt-wayland` binary is no longer produce.

My other question is can we use the `Cargo.lock` file in `src/pipe/modules/i-raw/rawloader-c/Cargo.lock` [seen here](https://github.com/hanatos/vkdt/blob/master/src/pipe/modules/i-raw/rawloader-c/Cargo.lock) or is that lock file not sufficient?
