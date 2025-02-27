From: "nfroger" <nfroger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/dhcpcd: fix hostname via DHCP
Date: Thu, 27 Feb 2025 08:23:53 +0000
Message-ID: <385348.c2687227395@nixpkgs.nixlore.dev>
In-Reply-To: <385348@nixpkgs.nixlore.dev>
References: <385348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385348#issuecomment-2687227395
X-GitHub-Login: nfroger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My guess would be that we add a default hostname option in the package's derivation inputs, which is not set by default, and we override that in the NixOS module to set it to `nixos`.
