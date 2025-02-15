From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ares: 141 -> 143, switch to CMake build system
Date: Sat, 15 Feb 2025 17:06:41 +0000
Message-ID: <379702.c2661006538@nixpkgs.nixlore.dev>
In-Reply-To: <379702@nixpkgs.nixlore.dev>
References: <379702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379702#issuecomment-2661006538
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When run with `--help` the `ares` binary displays usage information to standard output, but when run without any arguments it segfaults on my local `x86_64-linux` machine. I suspect that this might not be the expected behaviour.

![image](https://github.com/user-attachments/assets/d6883722-68c3-429a-b212-2986c9bd193b)
