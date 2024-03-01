From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: twisted/constantly sha2sum mismatch
Date: Fri, 01 Mar 2024 21:23:47 +0000
Message-ID: <292658.c1973939561@nixpkgs.nixlore.dev>
In-Reply-To: <292658@nixpkgs.nixlore.dev>
References: <292658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292658#issuecomment-1973939561
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The source tarball changed slightly.
```patch
diff --color -r /nix/store/pl8lgfhwqf4411s64vqlpz4lbxgqg96x-source/constantly/_version.py /nix/store/i4hyfnq2dc5fxpx3c2rnsrphn79wf25z-source/constantly/_version.py
29c29
<     git_refnames = " (HEAD -> trunk, tag: 23.10.4)"
---
>     git_refnames = " (tag: 23.10.4)"
