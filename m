From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/bcachefs: soft-deprecate 'linuxPackages_testing_bcachefs'
Date: Fri, 17 Nov 2023 15:12:53 +0000
Message-ID: <267640.c1816606386@nixpkgs.nixlore.dev>
In-Reply-To: <267640@nixpkgs.nixlore.dev>
References: <267640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267640#issuecomment-1816606386
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This may bit a controversial, but personally I think any bcachefs user knows the risk they took when installing it, especially if they installed it as their root partition. This is further supported by how niche bcachefs is.
Bcachefs has always been marked as testing in nixpkgs, which again, is another indicator.
I think it would be better to get everyone on-board with using linux_testing instead ASAP.
Of course, I defer to those who want to avoid breakage, even if I don't think this change is breaking enough to exclude from 23.11.
