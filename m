From: "brianmcgillion" <brianmcgillion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix: allow lighthouse the CAP_NET_BIND_SERVICE capability if serving dns
Date: Thu, 26 Dec 2024 07:10:43 +0000
Message-ID: <292016.c2562238547@nixpkgs.nixlore.dev>
In-Reply-To: <292016@nixpkgs.nixlore.dev>
References: <292016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292016#issuecomment-2562238547
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @WillPower3309, I encountered the issue recently with enabling the DNS, and the `capabilities` solved it locally. A little bit of necromancy, or is this patch direction finished?
