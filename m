From: "hexlic" <hexlic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plasma[56]: SDDM wayland session with no home requires `/bin/bash` (LDAP issue)
Date: Tue, 24 Sep 2024 12:08:41 +0000
Message-ID: <344185.c2371088625@nixpkgs.nixlore.dev>
In-Reply-To: <344185@nixpkgs.nixlore.dev>
References: <344185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344185#issuecomment-2371088625
X-GitHub-Login: hexlic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That would not work on anything other than nixos...
Maybe modifying the script to point to do `ln -s /bin/sh /run/current-system/sw/bin/bash` would be better?

Do you think something like
`SHELL="/run/current-system/sw/${SHELL}"`
makes sense?
What is the best way of doing it?
