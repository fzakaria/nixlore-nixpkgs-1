From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zfs root snapshot not found after updating to zfs 2.2.6
Date: Sun, 15 Sep 2024 14:47:14 +0000
Message-ID: <341542.c2351623897@nixpkgs.nixlore.dev>
In-Reply-To: <341542@nixpkgs.nixlore.dev>
References: <341542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341542#issuecomment-2351623897
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I don’t *think* it actually causes any problems—are you seeing any?

Also you may wish to consider switching to `initrd.systemd.enable = true` that may make the rollback more reliably ordered in the boot process (see also [this thread](https://discourse.nixos.org/t/impermanence-vs-systemd-initrd-w-tpm-unlocking/25167) for some guidance on specifying the unit).
