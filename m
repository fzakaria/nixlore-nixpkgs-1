From: "blackxored" <blackxored@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-firmware: amdgpu still broken on 20250621
Date: Thu, 26 Jun 2025 17:36:44 +0000
Message-ID: <419838.c3009248751@nixpkgs.nixlore.dev>
In-Reply-To: <419838@nixpkgs.nixlore.dev>
References: <419838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419838#issuecomment-3009248751
X-GitHub-Login: blackxored
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's interesting to me is only browsers crashing and no early boot output for me on a RX 6400 (dual GPU setup, but I disabled all Nvidia things), and neither the overlay, nor reverting back to working versions of linux-firmware fixes it, so I'm thinking there must be a combination of kernel + firmware. Last working kernel for me was 6.12.33. I haven't pinned that with linux-firmware from April yet though.
