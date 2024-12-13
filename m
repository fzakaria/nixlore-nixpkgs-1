From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam: all games say they are using 100+% cpu at all times(btop)
Date: Fri, 13 Dec 2024 12:28:32 +0000
Message-ID: <364814.c2541342464@nixpkgs.nixlore.dev>
In-Reply-To: <364814@nixpkgs.nixlore.dev>
References: <364814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364814#issuecomment-2541342464
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`btop` has an option to show the CPU load per core instead of accounting for all the cores.
If it is enabled and a program is multi-threaded, it may show that the CPU usage is above 100%.
