From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freecad: build with netgen enabled (fixes #382847)
Date: Fri, 23 May 2025 12:22:21 +0000
Message-ID: <408577.c2904248831@nixpkgs.nixlore.dev>
In-Reply-To: <408577@nixpkgs.nixlore.dev>
References: <408577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408577#issuecomment-2904248831
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, patching to `/tmp/` still crashes despite the `openat` now returning a valid file descriptor, see https://github.com/FreeCAD/FreeCAD/pull/21542#issuecomment-2904216291
