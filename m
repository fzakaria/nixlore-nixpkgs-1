From: "boomshroom" <boomshroom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: Add Limine as boot option
Date: Tue, 11 Mar 2025 20:23:40 +0000
Message-ID: <333655.c2715622866@nixpkgs.nixlore.dev>
In-Reply-To: <333655@nixpkgs.nixlore.dev>
References: <333655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333655#issuecomment-2715622866
X-GitHub-Login: boomshroom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The NixOS module has been merged. I'll be waiting for 25.05 to be released with the Limine module before adding documentation to the NixOS wiki. This also gives us time to mature the module and Limine package, add BIOS tests, enable BIOS by default in the Limine package, and pretty-ify the boot menu - I don't like how limine stretches the default wallpaper; and Limine will support longer entry names when I get around to implementing that, which will allow our entry names to match the systemd-boot module's entry names. So there's some chores left to do and we should wait until it's in a stable release to add it to the wiki IMO.

If you do change it so that the boot entries use the full label, could you at least keep an option to use the current behavior of putting the label in the comment? I personally like how clean it looks with just the generation number in the tree compared to systemd-boot. One of the big reasons I wanted Limine in the first place is because the current systemd-boot interface is ugly due to its limitations, and I rather avoid trying to mimic it.
