From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpftools: fix cross for riscv64-linux
Date: Sun, 05 Jan 2025 22:27:27 +0000
Message-ID: <371240.c2571771276@nixpkgs.nixlore.dev>
In-Reply-To: <371240@nixpkgs.nixlore.dev>
References: <371240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371240#issuecomment-2571771276
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've figured it out, it needs setting the `ARCH` explicitly...
