From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnutls: enable ktls support
Date: Tue, 02 Jan 2024 12:56:13 +0000
Message-ID: <278235.c1873993702@nixpkgs.nixlore.dev>
In-Reply-To: <278235@nixpkgs.nixlore.dev>
References: <278235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278235#issuecomment-1873993702
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat and needed enabled by setting ktls = true in [global] section:
https://www.gnutls.org/manual/html_node/Enabling_002fDisabling-system_002facceleration-protocols.html
