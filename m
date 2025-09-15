From: "SudoNova" <SudoNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: l2tp strongswan with networkmanager not working
Date: Mon, 15 Sep 2025 19:35:46 +0000
Message-ID: <375352.c3293652452@nixpkgs.nixlore.dev>
In-Reply-To: <375352@nixpkgs.nixlore.dev>
References: <375352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375352#issuecomment-3293652452
X-GitHub-Login: SudoNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just did what OP suggested and it got working.
I added `strongswan` to the list of my installed pkgs (and it didn't do the trick, no strongswan.conf is added to static etc files).
It's weird. Doesn't strongswan has a default config file?
