From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] justbuild: 1.2.1 -> 1.2.2
Date: Sat, 04 Nov 2023 11:32:14 +0000
Message-ID: <264198.r1713748020@nixpkgs.nixlore.dev>
In-Reply-To: <264198@nixpkgs.nixlore.dev>
References: <264198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264198#pullrequestreview-1713748020
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hash mismatch for me:

```
source> unpacking source archive /build/v1.2.2.tar.gz
error: hash mismatch in fixed-output derivation '/nix/store/h9m8ghs2snqx7m39cl14c4lzzzq8h16q-source.drv':
         specified: sha256-R7+R4CYVBpj5fzbjvwMxy0kXJehN7mCQdpWEgW4qCvY=
            got:    sha256-2gW/GCGc1+0znJ1UqoJJ/rTAOciSZGuEymTWgYyrOTk=
```

Perhaps the tag was force-pushed?
