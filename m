From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: Remove the nvim-cmp dependency on cmp-sources
Date: Sun, 24 Nov 2024 21:47:47 +0000
Message-ID: <358809.c2496251353@nixpkgs.nixlore.dev>
In-Reply-To: <358809@nixpkgs.nixlore.dev>
References: <358809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358809#issuecomment-2496251353
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If someone uses cmp plugin, I would assume they have already installed and configured cmp itself. Though, we should prevent adding `nvim-cmp` to dependencies somehow for the future.

I wouldn't worry about it here. I can add them as notes in https://github.com/NixOS/nixpkgs/pull/352277 when I flag them to not be checked because it will fail the automatic check.
