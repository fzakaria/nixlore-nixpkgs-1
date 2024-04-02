From: "slotThe" <slotThe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.kmonad: unbreak
Date: Tue, 02 Apr 2024 07:05:36 +0000
Message-ID: <300746.c2031226255@nixpkgs.nixlore.dev>
In-Reply-To: <300746@nixpkgs.nixlore.dev>
References: <300746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300746#issuecomment-2031226255
X-GitHub-Login: slotThe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If I understand this correctly, this is a user facing executable.

Yes. I know it's not best practice to upload executables to Hackage, but I wasn't the one to do it and at this point I'm just maintaining :)

> You might consider enabling separate bin outputs and doing something like `pkgs.kmonad = haskellPackages.kmonad.bin`?

Do you mind elaborating a bit on this?
