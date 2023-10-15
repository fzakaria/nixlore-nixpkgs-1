From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "firefox: default to speech synthesis enabled"
Date: Sun, 15 Oct 2023 20:55:09 +0000
Message-ID: <261058.c1763501652@nixpkgs.nixlore.dev>
In-Reply-To: <261058@nixpkgs.nixlore.dev>
References: <261058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261058#issuecomment-1763501652
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Every distro I know has speech dispatcher on by default because it's an accessibility feature.

Can you please tell me which one? Neither [Debian](https://packages.debian.org/bookworm/firefox-esr), nor [Ubuntu](https://packages.ubuntu.com/focal-updates/firefox), nor [Arch](https://archlinux.org/packages/extra/x86_64/firefox/), nor Fedora, nor FreeBSD ship it by default. Only Arch has it in it's optional section, neither Debian or Ubuntu even recommend or suggest it at all. 

Also on Fedora speech-dispatcher doesn't use mbrola but espeakng instead which has a whooping download size of 10 MB and is installed 30 MB. No one would be complaining about that and it would be a great change.
