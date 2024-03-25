From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: enable webrtcSupport on riscv
Date: Mon, 25 Mar 2024 23:02:09 +0000
Message-ID: <299027.c2019067053@nixpkgs.nixlore.dev>
In-Reply-To: <299027@nixpkgs.nixlore.dev>
References: <299027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299027#issuecomment-2019067053
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested building `pkgsCross.riscv64.{firefox-unwrapped,firefox-esr-unwrapped}` (Depends on https://github.com/NixOS/nixpkgs/pull/298001). Tested launching `pkgsCross.riscv64.firefox-unwrapped` under qemu-user (did not test actual webrtc functionality).
