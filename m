From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: epson-escpr2: `File "/nix/store/...-cups-progs/lib/cups/filter/epson-escpr-wrapper2" not available: No such file or directory`
Date: Tue, 03 Jun 2025 18:56:14 +0000
Message-ID: <394969.c2936746755@nixpkgs.nixlore.dev>
In-Reply-To: <394969@nixpkgs.nixlore.dev>
References: <394969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394969#issuecomment-2936746755
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~Can yo u share your respective part of the configuration?~
~Please be aware that there is in fact an escpr and an escpr2 driver.~
~For escpr the wrapper name would be correct without the 2.~

~So from first post I would expect that you accidentally added escpr instead escpr2 to your configuration.~


Edit: NVM did not see the first post.
I can double check on my end first somewhere next week
You might want to double check the system settings of your cups in the meantime, maybe it is choosing a wrong driver as the config is not declarative here.
