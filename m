From: "komar007" <komar007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxKernel.packages.linux: black screen/freeze after wake up from hibernate on amdgpu/framework laptop 13
Date: Sun, 29 Jun 2025 20:44:16 +0000
Message-ID: <413932.c3017089548@nixpkgs.nixlore.dev>
In-Reply-To: <413932@nixpkgs.nixlore.dev>
References: <413932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413932#issuecomment-3017089548
X-GitHub-Login: komar007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If anyone's interested, I've experienced a complete freeze after resume from hibernate on amdgpu, ryzen 5 7640U (framework 13 laptop) on 6.12.34, so I'm back to 6.12.31:) I guess something has been really unstable on the kernel side for AMD recently.
