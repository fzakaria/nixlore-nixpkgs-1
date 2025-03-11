From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: Add Limine as boot option
Date: Tue, 11 Mar 2025 19:55:08 +0000
Message-ID: <333655.c2715547092@nixpkgs.nixlore.dev>
In-Reply-To: <333655@nixpkgs.nixlore.dev>
References: <333655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333655#issuecomment-2715547092
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The NixOS module has been merged. I'll be waiting for 25.05 to be released with the Limine module before adding documentation to the NixOS wiki. This also gives us time to mature the module and Limine package, add BIOS tests, enable BIOS by default in the Limine package, and pretty-ify the boot menu - I don't like how limine stretches the default wallpaper; and Limine will support longer entry names when I get around to implementing that, which will allow our entry names to match the systemd-boot module's entry names. So there's some chores left to do and we should wait until it's in a stable release to add it to the wiki IMO.
