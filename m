From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/suricata: init module
Date: Wed, 26 Jun 2024 07:51:29 +0000
Message-ID: <313671.c2191048635@nixpkgs.nixlore.dev>
In-Reply-To: <313671@nixpkgs.nixlore.dev>
References: <313671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313671#issuecomment-2191048635
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~`af-xdp`, `dpdk` and `pcap` captures are currently not working as expected, only `af-packet` can be used. I'm trying to figure out why it's like this.~~
Update: All capture interfaces seam to be working now
