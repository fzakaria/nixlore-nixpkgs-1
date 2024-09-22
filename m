From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongoc: 1.27.6 -> 1.28.0
Date: Sun, 22 Sep 2024 11:46:51 +0000
Message-ID: <342953.c2366745043@nixpkgs.nixlore.dev>
In-Reply-To: <342953@nixpkgs.nixlore.dev>
References: <342953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342953#issuecomment-2366745043
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 342953` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- collectd

  1 package failed to build:

- n8n

  2 packages built:

- libmongocrypt
- mongoc

n8n build is fine on darwin with sandbox disabled, not a regression.
