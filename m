From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ustream-ssl: unstable-2023-11-11 -> 0-unstable-2024-03-26
Date: Tue, 14 May 2024 07:20:34 +0000
Message-ID: <305794.c2109460707@nixpkgs.nixlore.dev>
In-Reply-To: <305794@nixpkgs.nixlore.dev>
References: <305794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305794#issuecomment-2109460707
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 305794` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- uclient

  3 packages failed to build:

- libubox-mbedtls
- ubus
- ustream-ssl-mbedtls

  7 packages built:

- libubox
- libubox-nossl
- libubox-wolfssl
- uci
- uqmi
- ustream-ssl
- ustream-ssl-wolfssl
