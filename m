From: "gregorburger" <gregorburger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkmanager: set up /etc/ipsec.secrets as required by the L2TP plugin
Date: Wed, 20 Nov 2024 18:55:28 +0000
Message-ID: <340325.c2489327526@nixpkgs.nixlore.dev>
In-Reply-To: <340325@nixpkgs.nixlore.dev>
References: <340325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340325#issuecomment-2489327526
X-GitHub-Login: gregorburger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ncfavier does the libreswan module also need to be changed from `"ipsec.secrets".source` to `"ipsec.secrets".text`?
