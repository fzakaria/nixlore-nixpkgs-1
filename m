From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-gtk: use vendored colloid-gtk-theme
Date: Thu, 20 Jun 2024 16:52:05 +0000
Message-ID: <321293.c2181137002@nixpkgs.nixlore.dev>
In-Reply-To: <321293@nixpkgs.nixlore.dev>
References: <321293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321293#issuecomment-2181137002
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If we're going through with this PR, after how long do we deprecate it? I assume development will only take place in Colloid from now on.

The current derivation doesn't provide any theme output, this is fixing the derivation to actually work again.
