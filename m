From: "6543" <6543@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-firewall-tool: broken with nf_tables
Date: Sat, 02 Nov 2024 14:39:25 +0000
Message-ID: <353129.c2453011060@nixpkgs.nixlore.dev>
In-Reply-To: <353129@nixpkgs.nixlore.dev>
References: <353129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353129#issuecomment-2453011060
X-GitHub-Login: 6543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nft add rule inet nixos-fw input-allow tcp dport 3234 accept comment "added_by_nixos-firewall-tool"
```
```
nft -a list chain inet nixos-fw input-allow | grep added_by_nixos-firewall-tool
```
```
nft delete rule inet nixos-fw input-allow handle 23
```
