From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wireguard fails with useNetworkd = true if ipv6 is disabled
Date: Sun, 22 Dec 2024 13:34:31 +0000
Message-ID: <367370.c2558459097@nixpkgs.nixlore.dev>
In-Reply-To: <367370@nixpkgs.nixlore.dev>
References: <367370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367370#issuecomment-2558459097
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does setting `networking.enableIPv6 = false;` help?https://github.com/NixOS/nixpkgs/blob/d70bd19e0a38ad4790d3913bf08fcbfc9eeca507/nixos/modules/tasks/network-interfaces.nix#L1317-L1318

Edit: the issue seems to be here https://github.com/NixOS/nixpkgs/blob/d70bd19e0a38ad4790d3913bf08fcbfc9eeca507/nixos/modules/tasks/network-interfaces.nix#L1476
