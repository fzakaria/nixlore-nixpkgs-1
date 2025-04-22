From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Always use "nodev" for Grub to not fail on NVMe-powered AWS EC2 instances
Date: Tue, 22 Apr 2025 16:55:05 +0000
Message-ID: <311633.c2821931289@nixpkgs.nixlore.dev>
In-Reply-To: <311633@nixpkgs.nixlore.dev>
References: <311633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311633#issuecomment-2821931289
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was under the impression that we have udev rules that always create /dev/xvda . Can you give me an instance type for which this reproduces?

I'm going to close this as I don't think dropping this conditional is the right approach.
