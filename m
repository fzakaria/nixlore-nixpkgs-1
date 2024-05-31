From: "useranon350" <useranon350@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Contradictory Errors When Configuring Unusual Boot Setups
Date: Fri, 31 May 2024 23:40:44 +0000
Message-ID: <316285.c2143118164@nixpkgs.nixlore.dev>
In-Reply-To: <316285@nixpkgs.nixlore.dev>
References: <316285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316285#issuecomment-2143118164
X-GitHub-Login: useranon350
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I found the issue. GRUB is the default bootloader, but is automatically disabled if systemd boot is enabled. Other boot options do not appear to have the same effect.
