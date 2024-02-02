From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unifi: fix https firewall exception
Date: Fri, 02 Feb 2024 09:54:40 +0000
Message-ID: <285628.r1858822469@nixpkgs.nixlore.dev>
In-Reply-To: <285628@nixpkgs.nixlore.dev>
References: <285628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285628#pullrequestreview-1858822469
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Port `8843` is actually needed, see https://help.ui.com/hc/en-us/articles/218506997-UniFi-Network-Required-Ports-Reference. It's used for the Captive Portal.
I'm a little hesitant as to whether you should really "simply" open 8443 or whether you want to protect the controller more.
