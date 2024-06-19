From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: 3.29.3 -> 3.29.6
Date: Wed, 19 Jun 2024 11:05:18 +0000
Message-ID: <317127.c2178398353@nixpkgs.nixlore.dev>
In-Reply-To: <317127@nixpkgs.nixlore.dev>
References: <317127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317127#issuecomment-2178398353
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When building `castxml` (Using `nix build .#castxml`) on `aarch64-darwin` the build for boehm-gc failed the first time around (see [boehm-gc-8.2.6.drv.log](https://github.com/user-attachments/files/15899763/boehm-gc-8.2.6.drv.log) for details). Building `castxml` again succeeded. I'm uncertain wether that is good enough for folks to judge whether this PR is acceptable for approval also on darwin.
