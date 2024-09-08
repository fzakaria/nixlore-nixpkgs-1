From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eslint: fix darwin; eslint: 9.9.1 -> 9.10.0
Date: Sun, 08 Sep 2024 10:36:29 +0000
Message-ID: <340396.c2336634124@nixpkgs.nixlore.dev>
In-Reply-To: <340396@nixpkgs.nixlore.dev>
References: <340396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340396#issuecomment-2336634124
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still broken on x86_64-darwin.

Result of `nixpkgs-review pr 340396` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- eslint
