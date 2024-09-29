From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Problem with the Nvidia GPU
Date: Sun, 29 Sep 2024 11:16:40 +0000
Message-ID: <345255.c2381316742@nixpkgs.nixlore.dev>
In-Reply-To: <345255@nixpkgs.nixlore.dev>
References: <345255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345255#issuecomment-2381316742
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Next time this happens try to grab `dmesg` output or `journalctl -p err`, it may give more context.

Are you using proprietary or open source drivers? The open source nvidia drivers are recommended for this card by Nvidia.

For what it's worth, I'm also on a NVIDIA GeForce RTX 4060 laptop, and it generally has just been extremely buggy and prone to kernel panics on  any kernel before 6.8.
