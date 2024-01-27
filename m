From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix appliance-repart-image NixOS VM test
Date: Sat, 27 Jan 2024 16:48:27 +0000
Message-ID: <284174.c1913254879@nixpkgs.nixlore.dev>
In-Reply-To: <284174@nixpkgs.nixlore.dev>
References: <284174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284174#issuecomment-1913254879
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree as well, not 100% sure ovmf is the issue, though having the sector size option is helpful outside of this issue. I briefly tried using physical_block_size and logical_block_size at 4096 for the qemu disk device, which did not work. Haven't had time to debug further yet.
