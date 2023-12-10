From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] seabios: 1.16.2 -> 1.16.3 (plus misc updates)
Date: Sun, 10 Dec 2023 15:49:43 +0000
Message-ID: <271008.c1849001354@nixpkgs.nixlore.dev>
In-Reply-To: <271008@nixpkgs.nixlore.dev>
References: <271008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271008#issuecomment-1849001354
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The title indicates this is a simple bump, but the changes don't align with my expectations from such a version change. Can you provide more information into why the other changes are necessary?

I  have split the changes in "self-contained" units.
- The version bump was picked from ryanbot
- The finalAttrs design pattern and split outputs are standard
- The biosfile was moved from the "root" directory to a corresponding "LFS" directory entry.
- It implies the older references to such biosfile are now broken.

> 
> Is there a way to test seabios? 

Qemu is the most straightforward method.

> Does OVMF use seabios for CSM enabled firmwares?

Yes, according to the current package.
