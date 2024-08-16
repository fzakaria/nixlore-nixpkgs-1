From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Always use "nodev" for Grub to not fail on NVMe-powered AWS EC2 instances
Date: Fri, 16 Aug 2024 14:09:50 +0000
Message-ID: <311633.c2293583020@nixpkgs.nixlore.dev>
In-Reply-To: <311633@nixpkgs.nixlore.dev>
References: <311633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311633#issuecomment-2293583020
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We actually dont support non-EFI anymore on AWS and can probably rip all this code out.
