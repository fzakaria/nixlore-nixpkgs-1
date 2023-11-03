From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clifm 1.14.6 -> 1.15
Date: Fri, 03 Nov 2023 12:41:39 +0000
Message-ID: <263659.c1792370261@nixpkgs.nixlore.dev>
In-Reply-To: <263659@nixpkgs.nixlore.dev>
References: <263659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263659#issuecomment-1792370261
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please reword the commit to start with `clifm:`, otherwise ofborg doesn't understand it. :)

Also the shebangs in `$out/share/clifm/tools/` don't work on nixos, consider patching `#!/usr/bin/python3` to `#!/usr/bin/env python3`
