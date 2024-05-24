From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Common pattern of `.${stdenv.hostPlatform.system} or (throw "Unsupported platform: ${stdenv.hostPlatform.system}")` should be encapsulated in library function
Date: Fri, 24 May 2024 09:05:22 +0000
Message-ID: <314224.c2129013921@nixpkgs.nixlore.dev>
In-Reply-To: <314224@nixpkgs.nixlore.dev>
References: <314224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/314224#issuecomment-2129013921
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps this could be something that is handled by `mkDerivation`? As it is right now, this pattern makes overriding sources much harder, as they will be different depending on the platform.
