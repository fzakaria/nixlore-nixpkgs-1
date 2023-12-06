From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] groonga: add msgpack-c as default dependency
Date: Wed, 06 Dec 2023 15:22:48 +0000
Message-ID: <272203.r1767861124@nixpkgs.nixlore.dev>
In-Reply-To: <272203@nixpkgs.nixlore.dev>
References: <272203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272203#pullrequestreview-1767861124
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

diff LGTM, checked build log, `msgpack-c` is picked up.

Result of `nixpkgs-review pr 272203` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  11 packages built:

- groonga
- postgresql12JitPackages.pgroonga
- postgresql12Packages.pgroonga
- postgresql13JitPackages.pgroonga
- postgresql13Packages.pgroonga
- postgresql14JitPackages.pgroonga
- postgresql14Packages.pgroonga
- postgresqlJitPackages.pgroonga (postgresql15JitPackages.pgroonga)
- postgresqlPackages.pgroonga (postgresql15Packages.pgroonga)
- postgresql16JitPackages.pgroonga
- postgresql16Packages.pgroonga

cc @ericsagnes

Reviewed-by: NickCao <NickCao@users.noreply.github.com>
