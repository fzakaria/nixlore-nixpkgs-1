From: "dyatelok" <dyatelok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Keyboard doesn't work Tuxedo Polaris Gen 5
Date: Thu, 09 Nov 2023 18:52:14 +0000
Message-ID: <266139.c1804396437@nixpkgs.nixlore.dev>
In-Reply-To: <266139@nixpkgs.nixlore.dev>
References: <266139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266139#issuecomment-1804396437
X-GitHub-Login: dyatelok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've found a solutions to this problem. You have to apply this patch to the kernel: https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=0da9eccde3270b832c059ad618bf66e510c75d33
