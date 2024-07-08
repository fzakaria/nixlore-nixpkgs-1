From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Second monitor stops working after nvidia update
Date: Mon, 08 Jul 2024 22:00:11 +0000
Message-ID: <324252.c2215420827@nixpkgs.nixlore.dev>
In-Reply-To: <324252@nixpkgs.nixlore.dev>
References: <324252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324252#issuecomment-2215420827
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- What is the output of `ls -la /sys/class/drm`, this should list all outputs known by the drm subsystem.
- Also `xrandr --query`  to see what your XServer knows about.
- And finally `journalctl -b --grep "NVRM"` for logging from the kernel module.
