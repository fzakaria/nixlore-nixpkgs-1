From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/kernel: cannot control the modules load order
Date: Fri, 15 Aug 2025 19:36:47 +0000
Message-ID: <420419.c3192535566@nixpkgs.nixlore.dev>
In-Reply-To: <420419@nixpkgs.nixlore.dev>
References: <420419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420419#issuecomment-3192535566
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI I'm pretty sure the `softdep` thing only needs to be done for the `drm` module, not each individual GPU driver, with the exception of `nvidia`.
