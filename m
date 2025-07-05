From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] nixosTests: handleTest -> runTest, batch 2
Date: Sat, 05 Jul 2025 05:47:25 +0000
Message-ID: <414711.c3038185609@nixpkgs.nixlore.dev>
In-Reply-To: <414711@nixpkgs.nixlore.dev>
References: <414711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414711#issuecomment-3038185609
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The change renamed test name from `cassandra_4` to `cassandra` and introduced eval failure. Proposed a possible fix as:
- https://github.com/NixOS/nixpkgs/pull/422612
