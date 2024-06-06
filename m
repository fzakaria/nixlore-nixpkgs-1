From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: segmentation fault 0ad
Date: Thu, 06 Jun 2024 15:08:23 +0000
Message-ID: <312804.c2152775972@nixpkgs.nixlore.dev>
In-Reply-To: <312804@nixpkgs.nixlore.dev>
References: <312804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312804#issuecomment-2152775972
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, this issue does not occur on NixOS 24.11 on M1 Pro. Might be an x86_64-linux specific issue? Maybe try the `zeroadPackages.zeroad` package instead of the unwrapped + data one?
