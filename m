From: "Amondale" <Amondale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: GTK 2 removal
Date: Tue, 03 Nov 2026 17:58:05 +0000
Message-ID: <410814.c6611537532@nixpkgs.nixlore.dev>
In-Reply-To: <410814@nixpkgs.nixlore.dev>
References: <410814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410814#issuecomment-6611537532
X-GitHub-Login: Amondale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so I guess we're saying:
``` package = config.boot.kernelPackages.nvidiaPackages.legacy_470 ```
will just fail to compile in starting with ?{26.11 | 27.05} 

or ... I can decide to ignore the build errors and face the grim hell gtk2x will deliver?
