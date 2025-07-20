From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/users: users.users.root.isNormalUser = true; causes weird eval problem
Date: Sun, 20 Jul 2025 08:20:54 +0000
Message-ID: <424404.c3094307120@nixpkgs.nixlore.dev>
In-Reply-To: <424404@nixpkgs.nixlore.dev>
References: <424404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424404#issuecomment-3094307120
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we assign cfg.defaultUserShell in both branches?

Then we could move it out of the mkIf? 

@stupidcomputer
