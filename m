From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: 2.7.5 -> 2.7.6
Date: Sat, 09 Dec 2023 13:20:27 +0000
Message-ID: <273022.c1848408756@nixpkgs.nixlore.dev>
In-Reply-To: <273022@nixpkgs.nixlore.dev>
References: <273022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273022#issuecomment-1848408756
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 273022` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- styx
- styx.lib
- styx.themes

  1 package built:

- caddy

---

Result of `nixpkgs-review pr 273022` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- styx
- styx.lib
- styx.themes

  1 package built:

- caddy

---

ofborg failure on `x86_64-darwin` seems unrelated, and `styx` not building on `darwin` is unrelated to this bump as well
