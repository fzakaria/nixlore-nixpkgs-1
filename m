From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: fix a 17 year old bug by using --with-mantype=doc
Date: Wed, 25 Jun 2025 05:49:45 +0000
Message-ID: <419785.c3003420566@nixpkgs.nixlore.dev>
In-Reply-To: <419785@nixpkgs.nixlore.dev>
References: <419785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419785#issuecomment-3003420566
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To rule out terminal shenanigans:

On a normal tty on a 24.05 install:

![Screenshot_20250624_224539_Gallery.jpg](https://github.com/user-attachments/assets/96f6befc-a435-4874-830e-cf7349f40dda)

On a serial console on a 25.11 unstable install:

![Screenshot_20250624_224752_Gallery.jpg](https://github.com/user-attachments/assets/e41ca6fc-03af-4fb4-bb1e-5b17d7085c4e)
