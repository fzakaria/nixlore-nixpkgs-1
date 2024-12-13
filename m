From: "itepastra" <itepastra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module request: programs.librewolf
Date: Fri, 13 Dec 2024 09:10:55 +0000
Message-ID: <364819.c2540942849@nixpkgs.nixlore.dev>
In-Reply-To: <364819@nixpkgs.nixlore.dev>
References: <364819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364819#issuecomment-2540942849
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

have you tried using the firefox config and then adding `programs.firefox.package = pkgs.librewolf;`? 
I think that might just do what you want to achieve

Note: I haven't tried this myself but I think this should work
