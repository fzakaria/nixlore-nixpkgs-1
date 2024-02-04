From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/no-x-libs: add fastfetch
Date: Sun, 04 Feb 2024 23:23:46 +0000
Message-ID: <286341.c1925970690@nixpkgs.nixlore.dev>
In-Reply-To: <286341@nixpkgs.nixlore.dev>
References: <286341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286341#issuecomment-1925970690
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @khaneliman without these changes, it's building in aarch64-darwin?
> 
> Gonna try building on master real quick

Builds for me on master. @reckenrode thinks it's a header definition clashing with util-linux. Probably just throw it in the linux block of buildInputs?
