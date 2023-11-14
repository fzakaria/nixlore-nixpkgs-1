From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elmPackages.elm-i18next-gen: init at 1.1.0
Date: Tue, 14 Nov 2023 17:58:07 +0000
Message-ID: <267454.c1810833020@nixpkgs.nixlore.dev>
In-Reply-To: <267454@nixpkgs.nixlore.dev>
References: <267454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267454#issuecomment-1810833020
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wouldn't necessarily say deprecated, maybe more like discouraged. If I understand correctly, some packages can't (yet?) be packaged using `buildNpmPackage` and still need the old way but if packaging with `buildNpmPackage` works than that would be preferred.
