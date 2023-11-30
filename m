From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `environment.binsh` does no sanity checking
Date: Thu, 30 Nov 2023 16:37:27 +0000
Message-ID: <270978.c1834131631@nixpkgs.nixlore.dev>
In-Reply-To: <270978@nixpkgs.nixlore.dev>
References: <270978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270978#issuecomment-1834131631
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/8abf7c04993d786f5561d1c3ce35d0ebbc61ad1d/nixos/modules/config/shells-environment.nix#L142

These options exist to make the system structure clearer and easier to maintain, not for users to modify according to their own ideas. If you really have a good reason to touch them, you should be aware of what you are doing.
