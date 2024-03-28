From: "MarkRijckenberg" <MarkRijckenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steamwebhelper crashloops due to reading /run/current-system/sw/lib/libbeidpkcs11.so from ~/.pki/nssdb/pkcs11.txt on NixOS 24.05.20240323.44d0940 (Uakari) x86_64
Date: Thu, 28 Mar 2024 09:41:10 +0000
Message-ID: <298662.c2024781564@nixpkgs.nixlore.dev>
In-Reply-To: <298662@nixpkgs.nixlore.dev>
References: <298662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298662#issuecomment-2024781564
X-GitHub-Login: MarkRijckenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested on both my laptop and desktop PC.

Running "eid-nssdb remove"   solved the issue on both PCs, but that means support for chromium and brave browsers is removed.

I would prefer option 1 (fixing the eid-nssdb code), so we don't depend on using just one webbrowser (firefox)

@chvp : can you run "eid-nssdb add" and then launch steam to confirm that this bug is reproducible?
