From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bug on Floorp browser (no translation available, KDE theme break)
Date: Sun, 04 Feb 2024 14:21:59 +0000
Message-ID: <286009.c1925773489@nixpkgs.nixlore.dev>
In-Reply-To: <286009@nixpkgs.nixlore.dev>
References: <286009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286009#issuecomment-1925773489
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report!

> 1\. The translation module doesn't work and only english is available

I can reproduce that on the current stable 11.7.1 and unstable 11.9.0, as well. Works with the official binary from Flatpak, so definitely something funky on our end. Think I have found why, I'll open a PR as soon as I confirm that fixes it.

> 2\. Transparency on taskbar disappears as soon as I launch Floorp

I assume you mean the default KDE taskbar? I can spin up a VM with KDE in the next few days and see if it reproduces for me.

Would you mind trying an [official (binary) release](https://github.com/Floorp-Projects/Floorp?tab=readme-ov-file#linux) and see if it reproduces there? Just to quickly rule out upstream vs. our bug.
