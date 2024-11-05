From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: UKI direct boot
Date: Tue, 05 Nov 2024 18:40:47 +0000
Message-ID: <341357.c2457907778@nixpkgs.nixlore.dev>
In-Reply-To: <341357@nixpkgs.nixlore.dev>
References: <341357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341357#issuecomment-2457907778
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> With systemd v257, we provide a middle ground now: UKIs may now contain multiple "profiles": multiple sets of PE sections can be combined in different ways and then labelled as different profiles. Typically this would be used to build a single UKI that contains 1 kernel and 1 initrd, but 4 different kernel command lines, which would then be combined in 4 profiles, always combining the kernel/initrd and a different command line.

> is it possible to pick a profile automatically using eg. only efi vars or by passing an argument in efi shell? or are these completely "dumb" and meant to be parsed by a separate executable?

> you can invoke a UKI and prefix its command line with a string like `@4` to pick profile number 4. The rules are relatively strict and separate from the usual command line syntax, since we profile is parsed and remove from the cmdline before measurement. (the chosen profile is measured separetly).

https://mastodon.social/@pid_eins/113431706149996315
