From: "duament" <duament@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-firewall-tool: add nftables support
Date: Mon, 18 Dec 2023 07:23:16 +0000
Message-ID: <275126.c1859682445@nixpkgs.nixlore.dev>
In-Reply-To: <275126@nixpkgs.nixlore.dev>
References: <275126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275126#issuecomment-1859682445
X-GitHub-Login: duament
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The part pertaining the firewall tool looks pretty good to me though. I can't really review the nftables firewall change; if you want this merged quickly, do those in a separate PR.

Thanks for your quick review. Unfortunately the firewall tool change depends on the nftables firewall module change. It would be better not to separate them.
