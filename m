From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use pbkdf2 in luksFormat example in manual
Date: Sun, 17 Nov 2024 12:03:26 +0000
Message-ID: <324753.c2481226846@nixpkgs.nixlore.dev>
In-Reply-To: <324753@nixpkgs.nixlore.dev>
References: <324753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324753#issuecomment-2481226846
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should probably not recommend GRUB in the manual at all, since it’s undermaintained both upstream and in NixOS.
