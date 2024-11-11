From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kanidm: allow origin url ending without slash
Date: Mon, 11 Nov 2024 15:22:48 +0000
Message-ID: <355216.r2427568279@nixpkgs.nixlore.dev>
In-Reply-To: <355216@nixpkgs.nixlore.dev>
References: <355216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355216#pullrequestreview-2427568279
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me, this is required for kanidm 1.4.0.

I will also prepare an update to the provisioning tool to support the new `strict-redirect-url` option soon(TM).

Reviewed-by: oddlama <oddlama@users.noreply.github.com>
