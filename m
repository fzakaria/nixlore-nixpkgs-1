From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: piper-tts: Illegal instruction on RPI4
Date: Tue, 17 Jun 2025 23:52:46 +0000
Message-ID: <417684.c2982143325@nixpkgs.nixlore.dev>
In-Reply-To: <417684@nixpkgs.nixlore.dev>
References: <417684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417684#issuecomment-2982143325
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Run `dmesg` and show me which instruction it wanted to execution but couldn't. Also possibly the backtrace caught by coredumpctl using `coredumpctl debug` (requires gdb).

My first guess is that any fancy instruction call comes from onnxruntime fwiw.
