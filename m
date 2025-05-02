From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fex: add thunk libs
Date: Fri, 02 May 2025 08:21:11 +0000
Message-ID: <376850.c2846642516@nixpkgs.nixlore.dev>
In-Reply-To: <376850@nixpkgs.nixlore.dev>
References: <376850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376850#issuecomment-2846642516
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also watch out for this issue with 32-bit thunk libs: https://github.com/FEX-Emu/FEX/issues/4301

Luckily this turned out to be false observation. Dynamic linking should be compatible with FEX after all, so no special action is needed for 32-bit library forwarding.
