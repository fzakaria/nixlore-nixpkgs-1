From: "zernolo" <zernolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma6 system monitor fails to load sensors
Date: Wed, 29 Jan 2025 06:55:12 +0000
Message-ID: <297684.c2620847908@nixpkgs.nixlore.dev>
In-Reply-To: <297684@nixpkgs.nixlore.dev>
References: <297684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297684#issuecomment-2620847908
X-GitHub-Login: zernolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a similar problem:

![Image](https://github.com/user-attachments/assets/889aee6b-bd8c-4dda-b4a6-8dd6cc089529)

As I delete .cache/plasma-systemmonitor/ before open Plasma6 system monitor it appears well setted, but after close and reopen the problem starts again, putting me in an infinite loop.

Here are my pc info:
Operating System: Ubuntu Studio 24.10
KDE Plasma Version: 6.1.5
KDE Frameworks Version: 6.6.0
Qt Version: 6.6.2
Kernel Version: 6.11.0-1007-lowlatency (64-bit)
Graphics Platform: Wayland
Processors: 32 × AMD Ryzen 9 5900XT 16-Core Processor
Memory: 125.7 GiB of RAM
Graphics Processor: NVIDIA GeForce RTX 4060/PCIe/SSE2
