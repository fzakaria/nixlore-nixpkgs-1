From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lspce: 1.0.0-unstable-2024-02-03 -> 1.1.0-unstable-2024-07-13
Date: Sun, 14 Jul 2024 07:13:40 +0000
Message-ID: <326981.r2176592062@nixpkgs.nixlore.dev>
In-Reply-To: <326981@nixpkgs.nixlore.dev>
References: <326981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326981#pullrequestreview-2176592062
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixing `cargoHash` is enough to fix the build.

The old way of packaging makes more sense to me because `lspce` is an Emacs package which uses a dynamic module.

---

CI show another `cargoHash` [error][1].  Weird.

[1]: https://github.com/NixOS/nixpkgs/pull/326981/checks?check_run_id=27416440639
