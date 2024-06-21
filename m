From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] systemd: 255.9 -> 256.2
Date: Fri, 21 Jun 2024 03:16:34 +0000
Message-ID: <307068.c2181919718@nixpkgs.nixlore.dev>
In-Reply-To: <307068@nixpkgs.nixlore.dev>
References: <307068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307068#issuecomment-2181919718
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per the [above notification](https://github.com/NixOS/nixpkgs/pull/307068#ref-commit-92d9db6), I'm running this on my machine and it's going swimmingly. I do use `boot.initrd.systemd.root = "gpt-auto"` in order to get `systemd-gpt-auto-root` to detect the root filesystem partition, so consider that particular setting tested and working as well.
