From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openvpn3: v20 -> v23
Date: Mon, 07 Oct 2024 15:38:45 +0000
Message-ID: <326623.c2397274696@nixpkgs.nixlore.dev>
In-Reply-To: <326623@nixpkgs.nixlore.dev>
References: <326623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326623#issuecomment-2397274696
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, currently openvpn3 seems broken in some cases. I ran into https://github.com/NixOS/nixpkgs/issues/235986, https://github.com/OpenVPN/openvpn3-linux/issues/171 and this PR while searching for `Failed to disconnect tunnel (object does not exist)`. I guess the `_dev` version is needed to get it in some cases going?
