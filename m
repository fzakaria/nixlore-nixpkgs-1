From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sketchybar: use the new apple-sdk
Date: Thu, 31 Oct 2024 23:59:40 +0000
Message-ID: <352647.c2451039624@nixpkgs.nixlore.dev>
In-Reply-To: <352647@nixpkgs.nixlore.dev>
References: <352647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352647#issuecomment-2451039624
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@khaneliman I think we should add `(darwinMinVersionHook "10.13")`, as upstream set `x86_64-apple-macos10.13` here https://github.com/FelixKratz/SketchyBar/blob/ed1684d348fc4d4319c7f9835141524c524bacb3/makefile#L36
