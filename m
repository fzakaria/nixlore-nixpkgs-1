From: "GiggleSquid" <GiggleSquid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: IronyModManager
Date: Fri, 26 Apr 2024 22:39:26 +0000
Message-ID: <284696.c2080200968@nixpkgs.nixlore.dev>
In-Reply-To: <284696@nixpkgs.nixlore.dev>
References: <284696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284696#issuecomment-2080200968
X-GitHub-Login: GiggleSquid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm looking into potentially packaging this as well. But I'm not great at dotnet projects.

So as a temporary solution you *can* run the linux binary through the `steam-run` FHS.
Just download the "portable" release, extract, and execute à la `steam-run ./IronyModManager`
