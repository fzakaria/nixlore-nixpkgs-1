From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wpa_supplicant: can't use new secrets syntax in other fields than password
Date: Fri, 24 Jan 2025 10:15:18 +0000
Message-ID: <375303.c2612160708@nixpkgs.nixlore.dev>
In-Reply-To: <375303@nixpkgs.nixlore.dev>
References: <375303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375303#issuecomment-2612160708
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has been asked several times: the external storage is only supported by some specific fields, I think only `psk`, `sae_password` and `password` are currently implemented. `private_key_passwd` probably should, but it doesn't, yet.
(To be clear, this is implemented in wpa_supplicant, not in NixOS)

You could make a feature on the [mailing list](http://lists.infradead.org/mailman/listinfo/hostap), but I wouldn't put too much hope into it. I don't know how hard it is, if not too difficult I'll try to make a patch.

For `identity`, see https://github.com/NixOS/nixpkgs/issues/370938#issuecomment-2571569435.
