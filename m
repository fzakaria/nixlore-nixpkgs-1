From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tuxedo-drivers: init at 4.6.1
Date: Fri, 26 Jul 2024 16:08:17 +0000
Message-ID: <293017.c2253069092@nixpkgs.nixlore.dev>
In-Reply-To: <293017@nixpkgs.nixlore.dev>
References: <293017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293017#issuecomment-2253069092
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

while at it, you could add this to patch, to make it compile on 6.10 kernels (until upstream releases version with those changes) :
[fix-dot-owner.patch](https://github.com/user-attachments/files/16394102/fix-dot-owner.patch)
