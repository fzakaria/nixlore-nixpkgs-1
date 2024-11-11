From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Rstudio cranberry hibiscus
Date: Mon, 11 Nov 2024 20:13:01 +0000
Message-ID: <355089.c2468948417@nixpkgs.nixlore.dev>
In-Reply-To: <355089@nixpkgs.nixlore.dev>
References: <355089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355089#issuecomment-2468948417
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@b-rodrigues Could you elaborate? There's no error message, and no binaries? What's in /nix/store/5ar9h08rpgasqgdqamqgfja4bcpxy6mp-RStudio-2024.09.1+394/bin? Is it in the path?

EDIT: Actually, I also get something weird. compilation finished, but when I `nix build ./rstudioWrapper`, I get this:

> Builder called die: Cannot wrap '/nix/store/5ar9h08rpgasqgdqamqgfja4bcpxy6mp-RStudio-2024.09.1+394/bin/rstudio' because it is not an executable file
