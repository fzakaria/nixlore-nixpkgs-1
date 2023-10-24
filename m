From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/sway: add enableRealtime option"
Date: Tue, 24 Oct 2023 19:35:06 +0000
Message-ID: <263206.c1777903947@nixpkgs.nixlore.dev>
In-Reply-To: <263206@nixpkgs.nixlore.dev>
References: <263206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263206#issuecomment-1777903947
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I see no point in keeping the option at all if it just randomly breaks some apps, better remove it so it doesn't end up in stable nixos some time later.
> It seems more reasonable just to suggest setting pam limits in the wiki or something.
> 
> People are free to read this option again later if they actually make it work, although in my opinion benefit is questionable. 

For a counter point, this is recommended by upstream and definitely improves latency in my system (especially after compiling lots of packages).

We should keep the option and improve later instead of removing it.
