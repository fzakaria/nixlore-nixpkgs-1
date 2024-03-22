From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Adding SAE option/mechanism to wpa_supplicant.nix
Date: Fri, 22 Mar 2024 08:10:16 +0000
Message-ID: <265477.c2014552336@nixpkgs.nixlore.dev>
In-Reply-To: <265477@nixpkgs.nixlore.dev>
References: <265477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265477#issuecomment-2014552336
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it could make sense to rename "psk" to "password", considering that since wpa_supplicant implemented SAE this also sets the SAE password and the name is less technical; however I don't see how adding an ad-hoc "saePassword" option could be useful, if not making things even more confused than they already are.

In any case, I'm waiting for wpa_supplicant 2.13 to be released because that will include some changes to these options.
