From: "saygo-png" <saygo-png@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mission Center does not show GPU stats on AMD GPU
Date: Tue, 01 Jul 2025 22:19:31 +0000
Message-ID: <294143.c3025689594@nixpkgs.nixlore.dev>
In-Reply-To: <294143@nixpkgs.nixlore.dev>
References: <294143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294143#issuecomment-3025689594
X-GitHub-Login: saygo-png
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We have just merged the update to `1.0.2`. Can you tell me if it now works?

Sadly it still doesn't, i'm also running the AMD Radeon RX 6600 like the person above. It spits out an error in the console, not sure if its significant, it did that on 0.6.2 too.
My setup is specific in that i also have a an integrated gpu.

Tested on this commit, the "pc" configuration  https://github.com/saygo-png/nixos/commit/ef25ff24e882c69de3d165776f219155b571d9fa

![Image](https://github.com/user-attachments/assets/41341b66-7555-481f-9ce4-1a67f26ebcd3)
