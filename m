From: "Strum355" <Strum355@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtwebengine: mark as broken on darwin
Date: Fri, 07 Jun 2024 14:48:48 +0000
Message-ID: <312987.c2155001310@nixpkgs.nixlore.dev>
In-Reply-To: <312987@nixpkgs.nixlore.dev>
References: <312987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312987#issuecomment-2155001310
X-GitHub-Login: Strum355
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not compatible with macOS 11

`stdenv.hostPlatform.darwinMinVersion` returns 11 on (I believe) pretty much all current darwin versions, even on my existing 14.4 macbook, resulting in this package not building on any mac that Im aware of. Is this intentional? Doesnt seem to match what the comment states about it being specific to macOS 11

cc @reckenrode on how these variables are defined/what they mean
