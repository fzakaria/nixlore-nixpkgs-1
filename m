From: "lordcirth" <lordcirth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixUnstable deprecation
Date: Tue, 09 Jul 2024 16:30:02 +0000
Message-ID: <323711.c2218143964@nixpkgs.nixlore.dev>
In-Reply-To: <323711@nixpkgs.nixlore.dev>
References: <323711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323711#issuecomment-2218143964
X-GitHub-Login: lordcirth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This error was confusing because I was using `nix.package = pkgs.nixUnstable` which was not found by grepping for "nixVersions.unstable". Removing this alias or replacing it with an error would result in clearer messages.
