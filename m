From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] treewide: unpin python311
Date: Sat, 14 Jun 2025 15:06:52 +0000
Message-ID: <412204.c2972821556@nixpkgs.nixlore.dev>
In-Reply-To: <412204@nixpkgs.nixlore.dev>
References: <412204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412204#issuecomment-2972821556
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR i linked has other issues, notably the freecad plugin it attempts to introduce just segfaults. So this should be a separate PR. I'd appreciate if you do renderdoc. As for freecad, i already considered straight dropping the qt5 version (which would actually allow unpinning python)
