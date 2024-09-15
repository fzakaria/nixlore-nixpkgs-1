From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qubes-vmm-xen: init at 4.19.0-5, qubes-seabios: init at 4.0.2
Date: Sun, 15 Sep 2024 00:35:25 +0000
Message-ID: <341429.c2351250396@nixpkgs.nixlore.dev>
In-Reply-To: <341429@nixpkgs.nixlore.dev>
References: <341429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341429#issuecomment-2351250396
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `qubes-vmm-xen.passthru.efi` has value `"boot/xen-4.19.0-3.efi"`, but the file is in fact called `"boot/xen-4.19.0.efi"`

oops. fixed.
