From: "nfroger" <nfroger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/dhcpcd: fix hostname via DHCP
Date: Wed, 26 Feb 2025 23:14:21 +0000
Message-ID: <385348.c2686419156@nixpkgs.nixlore.dev>
In-Reply-To: <385348@nixpkgs.nixlore.dev>
References: <385348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385348#issuecomment-2686419156
X-GitHub-Login: nfroger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for this fix, it's much better than the workaround I had found.

About the dhcpcd package and the `"--with-default-hostname=nixos"` flag, I'm unsure about nixpkgs policy regarding this because it is NixOS specific and Nix packages are meant to run on other operating systems as well, so I'm wondering if it's acceptable. I'm not an expert on the subject so feel free to correct me if I'm wrong.
