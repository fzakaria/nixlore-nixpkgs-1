From: "gvolpe" <gvolpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: epson-escpr2: `File "/nix/store/...-cups-progs/lib/cups/filter/epson-escpr-wrapper2" not available: No such file or directory`
Date: Tue, 03 Jun 2025 17:50:14 +0000
Message-ID: <394969.c2936493020@nixpkgs.nixlore.dev>
In-Reply-To: <394969@nixpkgs.nixlore.dev>
References: <394969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394969#issuecomment-2936493020
X-GitHub-Login: gvolpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found that I have this `/nix/store/n3g86l9n3ina4b6gm5rchn0rvjsans8b-cups-progs/lib/cups/filter/epson-escpr-wrapper2`, but the CUPS service is looking for `epson-escpr-wrapper` instead of `epson-escpr-wrapper2`. 

That must be a misconfiguration somewhere in the derivation?
