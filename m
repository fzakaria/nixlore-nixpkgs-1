From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support for Coldcard (Coinkite's hardware wallet) in the "electrum" package
Date: Sat, 28 Sep 2024 09:10:39 +0000
Message-ID: <343899.c2380576564@nixpkgs.nixlore.dev>
In-Reply-To: <343899@nixpkgs.nixlore.dev>
References: <343899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343899#issuecomment-2380576564
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@felipelalli as I stated above - the safetlib dependency is a red herring and it should not needed for coldcard support, not needed for bitbox support, not needed for jade support, etc. 

did adding the safet dependency fix the coldcard support for you?

if it did, we need to dig in why this happened and we need to open issue with electrum, because it should work without this library installed.
