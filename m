From: "gray-heron" <gray-heron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iso-image: improved grub and media config
Date: Mon, 16 Dec 2024 14:19:21 +0000
Message-ID: <279994.c2545752892@nixpkgs.nixlore.dev>
In-Reply-To: <279994@nixpkgs.nixlore.dev>
References: <279994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279994#issuecomment-2545752892
X-GitHub-Login: gray-heron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When you say redundant do you mean it's possible to write to the [El Torito boot catalog](https://wiki.osdev.org/El-Torito) with just `isoImage.contents`? How?

Okay, I will look into the bootloader entries, it shouldn't be _that_ difficult to make something like `grubEntries` and `syslinuxEntries`. Just a question what to expose so it makes most sense. Any ideas appreciated.
