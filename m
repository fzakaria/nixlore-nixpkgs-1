From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mongodb: mongodb-5_0 -> mongodb-7_0; mongodb-5_0: drop; unifi: unifi7 -> unifi8; unifi{7,-video}: drop
Date: Tue, 01 Oct 2024 15:30:33 +0000
Message-ID: <345625.c2386336101@nixpkgs.nixlore.dev>
In-Reply-To: <345625@nixpkgs.nixlore.dev>
References: <345625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345625#issuecomment-2386336101
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`unifi7` was marked as vulnerable anyway, so I’ve dropped it.

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 tests built:

- nixosTests.mongodb
- nixosTests.unifi.unifi8

  1 package built:

- mongodb
