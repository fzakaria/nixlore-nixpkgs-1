From: "hehongbo" <hehongbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xen: patch `libxl` to search for `qemu-system-i386` properly
Date: Wed, 18 Dec 2024 11:29:08 +0000
Message-ID: <365890.c2551075618@nixpkgs.nixlore.dev>
In-Reply-To: <365890@nixpkgs.nixlore.dev>
References: <365890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365890#issuecomment-2551075618
X-GitHub-Login: hehongbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed the message from the former patch file (contains error). Let me know if we decide to use the patch that enables xl to find `qemu-system-i386` in PATH, or just remove the check at first and wait for the response of upstream.
