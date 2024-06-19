From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] haskellPackages: another round of mass-rebuilds
Date: Wed, 19 Jun 2024 11:38:58 +0000
Message-ID: <318363.c2178481831@nixpkgs.nixlore.dev>
In-Reply-To: <318363@nixpkgs.nixlore.dev>
References: <318363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318363#issuecomment-2178481831
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ghcjs-dom-hello is failing on aarch64-darwin

I think it's not specific to the package and needs the cctools bump, see https://github.com/NixOS/nixpkgs/pull/316277#issue-2328679911

> I think building ghcjs-base simply makes no sense on these plattforms does it?
Is that a result of removing the  = null overrides from configuration-common?

Correct

> ghcjs-base and ghcjs-websockets are currently failing on all linux and darwin platforms

https://github.com/NixOS/nixpkgs/pull/321004
