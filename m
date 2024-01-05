From: "mdehollander" <mdehollander@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] morgen: 3.0.1 -> 3.1.6
Date: Fri, 05 Jan 2024 16:43:00 +0000
Message-ID: <274212.c1878962191@nixpkgs.nixlore.dev>
In-Reply-To: <274212@nixpkgs.nixlore.dev>
References: <274212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274212#issuecomment-1878962191
X-GitHub-Login: mdehollander
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     1. We can download morgen 3.0.1 with the old link structure (i.e. https://download.todesktop.com/210203cqcj00tw1/morgen-3.0.1.deb), but not with the new one: https://dl.todesktop.com/210203cqcj00tw1/versions/3.0.1/linux/deb (Error 500)
> 
>     2. Neither version 3.1.3 nor 3.1.4 are downloadable by either link structure:
>        a. 3.1.3 old: https://download.todesktop.com/210203cqcj00tw1/morgen-3.1.3.deb (Error 404)
>        b. 3.1.3 new: https://dl.todesktop.com/210203cqcj00tw1/versions/3.1.3/linux/deb (Error 500)
>        c. 3.1.4 old: https://download.todesktop.com/210203cqcj00tw1/morgen-3.1.4.deb (Error 404)
>        d. 3.1.4 new: https://dl.todesktop.com/210203cqcj00tw1/versions/3.1.4/linux/deb (Error 500)
> 

I send David from ToDesktop a message and he fixed the new link structure (with version) in 1h or so. Above links with a 500 error do work now. Assuming this link is stable (or can be fixed quickly), this might help fix the packaging issues.
