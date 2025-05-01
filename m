From: "Petingoso" <Petingoso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] olympus{,-unwrapped}: init at 25.04.20.01
Date: Thu, 01 May 2025 20:14:08 +0000
Message-ID: <309327.c2845674624@nixpkgs.nixlore.dev>
In-Reply-To: <309327@nixpkgs.nixlore.dev>
References: <309327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309327#issuecomment-2845674624
X-GitHub-Login: Petingoso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: after testing myself the overrides, i cannot seem to properly change the resulting package.
`nix-build . -A olympus --arg skipHandlerCheck true` for example. I ask for someone to try reproduce and if so or to help find what's wrong.
