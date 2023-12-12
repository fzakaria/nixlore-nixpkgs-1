From: "amalgame21" <amalgame21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Apparmor service fails to start after nixos-rebuild switch
Date: Tue, 12 Dec 2023 09:13:25 +0000
Message-ID: <273164.c1851590408@nixpkgs.nixlore.dev>
In-Reply-To: <273164@nixpkgs.nixlore.dev>
References: <273164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273164#issuecomment-1851590408
X-GitHub-Login: amalgame21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same for the `aa-remove-unknown[12345]: ERROR: Unable to read apparmorfs profiles file` issues after `nixos-rebuild switch`.
However do a `systemctl restart apparmor.service` after that just fine.
