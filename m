From: "MangoIV" <MangoIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wire-desktop: add ozone platform hint for wayland
Date: Thu, 03 Oct 2024 15:18:09 +0000
Message-ID: <335608.c2391691865@nixpkgs.nixlore.dev>
In-Reply-To: <335608@nixpkgs.nixlore.dev>
References: <335608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335608#issuecomment-2391691865
X-GitHub-Login: MangoIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tried to replicate what gitkraken does and this is what I came up with: https://github.com/NixOS/nixpkgs/pull/346189

however, I'm not entirely sure why this works while it doesn't work without doing the buildPackages thing. Maybe someone can enlighten me. Perhaps also someone can try it out with `X`? :pleading_face:
