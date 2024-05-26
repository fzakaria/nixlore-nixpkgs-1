From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] koboldcpp: init at 1.66
Date: Sun, 26 May 2024 18:54:01 +0000
Message-ID: <314450.c2132361649@nixpkgs.nixlore.dev>
In-Reply-To: <314450@nixpkgs.nixlore.dev>
References: <314450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314450#issuecomment-2132361649
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For macOS Support you will need to add `CoreServices` and `Accelerate`

For Metal support you will need to add `Foundation` and `Metal`

To the `NIX_CFLAGS_COMPILE`

https://github.com/NixOS/nixpkgs/blob/e10e8912a8b8681c43857dcd9948e4499d14f80d/pkgs/by-name/ko/koboldcpp/package.nix#L99-L110
