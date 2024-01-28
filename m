From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongodb: mask Linux-only buildInputs on other platforms
Date: Sun, 28 Jan 2024 20:18:42 +0000
Message-ID: <284605.c1913710363@nixpkgs.nixlore.dev>
In-Reply-To: <284605@nixpkgs.nixlore.dev>
References: <284605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284605#issuecomment-1913710363
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 284605` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- mongodb-4_4
- mongodb-5_0

  1 package built:

- mongodb (mongodb-6_0)
