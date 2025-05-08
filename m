From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] SDL_compat: set rpath during installation; add tests
Date: Thu, 08 May 2025 20:37:04 +0000
Message-ID: <405305.c2864251215@nixpkgs.nixlore.dev>
In-Reply-To: <405305@nixpkgs.nixlore.dev>
References: <405305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405305#issuecomment-2864251215
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And the winner is: the community builder!
On a more serious note: The failures look fine, most of these are known already. Some even have fixes ready, like freewheeling (https://github.com/NixOS/nixpkgs/pull/404620) and xwax (https://github.com/NixOS/nixpkgs/pull/402378).
Perl SDL and directvnc fails to Gcc14.
