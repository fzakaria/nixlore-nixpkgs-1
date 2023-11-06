From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-firewall-tool: init at 0.0.1
Date: Mon, 06 Nov 2023 01:33:17 +0000
Message-ID: <265685.r1714140830@nixpkgs.nixlore.dev>
In-Reply-To: <265685@nixpkgs.nixlore.dev>
References: <265685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265685#pullrequestreview-1714140830
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There should at least be a check if the system uses nftables or iptables, because if `networking.nftables.enable = true;` the firewall also uses nftables. You could also add the script to the iptables firewall module since the script is only makes sense on NixOS anyways
