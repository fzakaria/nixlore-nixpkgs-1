From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] edk2: cross-compilation fix
Date: Tue, 14 May 2024 11:58:30 +0000
Message-ID: <311317.c2110018542@nixpkgs.nixlore.dev>
In-Reply-To: <311317@nixpkgs.nixlore.dev>
References: <311317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311317#issuecomment-2110018542
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @RaitoBezarius I would like to send it upstream, but that there is an urgency with 24.05 cutoff to get this in When I do, I post link to PR here for reference purposes.
> 
> (in nixos sandbox I am sure, that $CC == gcc for _build_, but for upstreaming it not enough, looking in their configuration system now)

There's no urgency with 24.05, we can backport it if needed.
