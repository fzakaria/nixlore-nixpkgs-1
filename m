From: "xddxdd" <xddxdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pocl: init at 6.0
Date: Tue, 04 Jun 2024 05:57:34 +0000
Message-ID: <261736.c2146673158@nixpkgs.nixlore.dev>
In-Reply-To: <261736@nixpkgs.nixlore.dev>
References: <261736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261736#issuecomment-2146673158
X-GitHub-Login: xddxdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried injecting library search path of `libgcc.a` and `libgcc_s.so` to `ld` command which fixed the problem. Hashcat works for me now.

Here is my updated package: https://gist.github.com/xddxdd/3627283c38e3db9a5e7f18d25d3a0bcb
