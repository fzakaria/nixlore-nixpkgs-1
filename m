From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs Version of prismlauncher can't see libraries located in The mods directory
Date: Sun, 22 Dec 2024 21:39:55 +0000
Message-ID: <367452.c2558610816@nixpkgs.nixlore.dev>
In-Reply-To: <367452@nixpkgs.nixlore.dev>
References: <367452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367452#issuecomment-2558610816
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is using `System.load` which in turns will use `dlopen`. It will work if configured correctly. nix-ld might not work, as the Java binary will probably use its linked ld-linux.so over the system's `nix-ld`
