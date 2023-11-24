From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdm core dumps with budgie-desktop because of missing xwayland-allow-byte-swapped-clients in mutter gsettings schema
Date: Fri, 24 Nov 2023 00:07:33 +0000
Message-ID: <269446.c1825010343@nixpkgs.nixlore.dev>
In-Reply-To: <269446@nixpkgs.nixlore.dev>
References: <269446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269446#issuecomment-1825010343
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This causes `gdm` to crash during startup making Budgie DE setup unusable.

Are you using Budgie alongside another desktop? Otherwise LightDM is the preferred choice for Budgie, but I will still look into this.
