From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] use botan3 in more places
Date: Mon, 08 Apr 2024 10:48:15 +0000
Message-ID: <298670.c2042432551@nixpkgs.nixlore.dev>
In-Reply-To: <298670@nixpkgs.nixlore.dev>
References: <298670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298670#issuecomment-2042432551
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* https://github.com/rnpgp/rnp main already supports botan3
* monotone will likely never support botan3
* softhsm currently does not support botan3, see e.g. https://github.com/opendnssec/SoftHSMv2/issues/719
* qownnotes currently does not work with botan3 https://github.com/pbek/QOwnNotes/issues/2786
* biboumi does not support botan3, even in upstream git
