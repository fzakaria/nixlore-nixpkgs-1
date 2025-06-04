From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/system/boot/luksroot.nix: cryptsetup-askpass never exits
Date: Wed, 04 Jun 2025 12:13:23 +0000
Message-ID: <413165.c2939804071@nixpkgs.nixlore.dev>
In-Reply-To: <413165@nixpkgs.nixlore.dev>
References: <413165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413165#issuecomment-2939804071
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tested and the remote unlock seems to be working correctly for me.
To unlock I use this command (because the "passphrase" is a random string stored in a file):
`ssh root@host 'cat > /crypt-ramfs/passphrase' < boot.key`
