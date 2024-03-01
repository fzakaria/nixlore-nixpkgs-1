From: "Lyndeno" <Lyndeno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Plasma 6
Date: Fri, 01 Mar 2024 21:44:13 +0000
Message-ID: <286522.c1973966636@nixpkgs.nixlore.dev>
In-Reply-To: <286522@nixpkgs.nixlore.dev>
References: <286522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286522#issuecomment-1973966636
X-GitHub-Login: Lyndeno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So, the problem seems to be that when a new `ksycoca6_.....` file is created in the `.cache`, plasma just completely ignores it and happily continues to use whichever one it has been using. A workaround (for now) is to manually run `rm ~/.cache/ksycoca*` (or add it to your activation scripts, lol) after every `nixos-rebuild`, and this should take care of things.
> 
> Still, it'd be nice to know if this is a NixOS issue, or an upstream issue. Feels like it could be either?

If anyone else if affected: #292632
