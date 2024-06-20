From: "erri120" <erri120@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: 0.4.1 -> 0.5.2
Date: Thu, 20 Jun 2024 10:42:31 +0000
Message-ID: <318647.c2180367357@nixpkgs.nixlore.dev>
In-Reply-To: <318647@nixpkgs.nixlore.dev>
References: <318647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318647#issuecomment-2180367357
X-GitHub-Login: erri120
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> -p:Version=${APP_VERSION} probably isn't necessary, I'd guess.

You do want to set the version somewhere. I don't know if you magic nix script already does that, but the version should be passed into the build.
