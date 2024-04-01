From: "Titaniumtown" <Titaniumtown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: environment.plasma6.excludePackages does not work
Date: Mon, 01 Apr 2024 21:41:41 +0000
Message-ID: <300788.c2030610556@nixpkgs.nixlore.dev>
In-Reply-To: <300788@nixpkgs.nixlore.dev>
References: <300788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300788#issuecomment-2030610556
X-GitHub-Login: Titaniumtown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Welp! You were right @SuperSandro2000. It was kate. I was doing `pkgs.kate` instead of `kdePackages.kate`. Thank you so much!
