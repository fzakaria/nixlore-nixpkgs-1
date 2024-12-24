From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/fcitx5: handle multi-line string and escape in quickPhrase
Date: Tue, 24 Dec 2024 18:34:27 +0000
Message-ID: <367332.c2561340521@nixpkgs.nixlore.dev>
In-Reply-To: <367332@nixpkgs.nixlore.dev>
References: <367332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367332#issuecomment-2561340521
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought mb means 码表. It's parsed with [this function](https://github.com/fcitx/fcitx5/blob/c0e1c7ed185ef26b61367e060bafcf52db9fcafb/src/modules/quickphrase/quickphraseprovider.cpp#L66). I thought it's a simple custom format.
