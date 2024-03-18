From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iso-image: Support systemd initrd
Date: Mon, 18 Mar 2024 20:56:45 +0000
Message-ID: <291750.c2004973653@nixpkgs.nixlore.dev>
In-Reply-To: <291750@nixpkgs.nixlore.dev>
References: <291750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291750#issuecomment-2004973653
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  @K900 Fixed the recovery shell thing; though not in a way compliant with the boot.shell_on_fail thing, which is why that's in the todo list


What does that mean? From my understanding, the `boot.shell_on_fail` does not exist under systemd initrd, it's just systemd emergency access and that requires manual upgrades, I'd say?
