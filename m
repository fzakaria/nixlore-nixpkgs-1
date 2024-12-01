From: "eihqnh" <eihqnh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poac: 0.5.1 -> 0.10.1
Date: Sun, 01 Dec 2024 14:30:22 +0000
Message-ID: <342790.c2509794155@nixpkgs.nixlore.dev>
In-Reply-To: <342790@nixpkgs.nixlore.dev>
References: <342790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342790#issuecomment-2509794155
X-GitHub-Login: eihqnh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hum I notice that poac fails to build on darwin. Can you either fix this or mark it as broken on this platform ? (Like this: https://github.com/NixOS/nixpkgs/blob/master/pkgs/misc/jackaudio/jack1.nix#L38 )

done
Looks like broken on x86-darwin
https://github.com/qwqawawow/nixpkgs-test/actions/runs/12106089993/job/33751464640
build on nixpkgs master [13c672](https://github.com/NixOS/nixpkgs/commit/13c6725c19125c43de87e0579214d2cbef4426b4)

Thank you for your guidance. I feel ashamed for not carefully reading the manual and am deeply grateful.
