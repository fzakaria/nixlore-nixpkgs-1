From: "accelbread" <accelbread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tpm2-pkcs11: Fix --with-fapi flag.
Date: Thu, 28 Dec 2023 05:23:36 +0000
Message-ID: <277023.c1870835375@nixpkgs.nixlore.dev>
In-Reply-To: <277023@nixpkgs.nixlore.dev>
References: <277023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277023#issuecomment-1870835375
X-GitHub-Login: accelbread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems the change is after the latest released version?
Looking at https://github.com/tpm2-software/tpm2-pkcs11/compare/1.9.0...master

Also tested the fapiSupport parameter which seems to be working for me ATM.
