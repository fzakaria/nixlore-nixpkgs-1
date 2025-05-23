From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freecad: build with netgen enabled (fixes #382847)
Date: Fri, 23 May 2025 12:16:50 +0000
Message-ID: <408577.c2904234189@nixpkgs.nixlore.dev>
In-Reply-To: <408577@nixpkgs.nixlore.dev>
References: <408577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408577#issuecomment-2904234189
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder if that function was not being called before?

I suspect people run freecad in containers a lot. Writing to / isn't much of an issue in flatpak i believe, fuse just hides that away? But indeed, this is a bit surprising. It might also just be noone was running netgen to start with...
