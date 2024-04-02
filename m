From: "phip1611" <phip1611@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: init ansi module
Date: Tue, 02 Apr 2024 11:52:31 +0000
Message-ID: <267189.c2031839419@nixpkgs.nixlore.dev>
In-Reply-To: <267189@nixpkgs.nixlore.dev>
References: <267189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267189#issuecomment-2031839419
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased it and removed the background color support, @infinisil 

>  I'm guessing that's not your main use case.

No, using `pkgs.ansi` for scripts is fine. However, some more styling for Nix-related error and warn messages is a nice-to-have.
