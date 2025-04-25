From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-container-toolkit: 1.15.0-rc.3 -> 1.17.5
Date: Fri, 25 Apr 2025 11:19:33 +0000
Message-ID: <367769.c2830137627@nixpkgs.nixlore.dev>
In-Reply-To: <367769@nixpkgs.nixlore.dev>
References: <367769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367769#issuecomment-2830137627
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Or do you mean a changelog for the missing binaries? 

This, exactly.

> These binaries that we stopped including were useless for our users, as they serve the purpose of configuring the host (that we do automatically at the NixOS level.)

Well, I'm writing on this PR because it broke our config, so I think they are used by some users. ;)
The upstream nixos module is only one way to consume a package.
