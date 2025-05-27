From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_pkgs/phosh,phoc:_0.44.1_=E2=86=92_0.48.0_&_pkgs?= =?utf-8?q?/phrog:_init?=
Date: Tue, 27 May 2025 10:26:26 +0000
Message-ID: <408420.c2912000843@nixpkgs.nixlore.dev>
In-Reply-To: <408420@nixpkgs.nixlore.dev>
References: <408420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408420#issuecomment-2912000843
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @hustlerone I have both a PinePhone and a Lenovo Krane (i.e. aarch64 phone and tablet) in use currently, however still stuck on 24.11 since Phosh seemed to not start on 25.05 on either (been a week since I tested tho). If the issue I'm describing here is unrelated and you need someone to test this feel free to ping me.
> 
> I'm currently out of spoons and have about a dozen other issues so I can't really help with the PR itself, just offering to throw the PR onto some devices if needed.

The systemd service that's provided by the module is busted (doesn't work with phosh 47 and it only allows one user). Try using something like greetd or lightdm (I have tested with tuigreet and it works fine, although you gotta copypaste half the module to set it all up).

Once I get phrog to work as a greetd greeter we should be golden
