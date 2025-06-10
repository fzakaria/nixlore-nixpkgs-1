From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lima: 1.0.7 -> 1.1.1 with extracting lima-additional-guestagents
Date: Tue, 10 Jun 2025 07:24:29 +0000
Message-ID: <415093.c2957963360@nixpkgs.nixlore.dev>
In-Reply-To: <415093@nixpkgs.nixlore.dev>
References: <415093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415093#issuecomment-2957963360
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for feedback, I've added the mentions in `longDescription` such as https://github.com/NixOS/nixpkgs/pull/415093/commits/431e25f4977b83777ad39c6779f7de2c91688fc7. 

However after that, While writing tests, I noticed Lima doesn't detect guest agents from other packages via `limactl info`, unlike Homebrew. To enable this integration, I'm implementing `withAdditionalGuestAgents` input.
