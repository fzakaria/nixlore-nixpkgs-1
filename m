From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot_4: rename package to fit godot3
Date: Sun, 09 Jun 2024 21:49:53 +0000
Message-ID: <318609.c2156804612@nixpkgs.nixlore.dev>
In-Reply-To: <318609@nixpkgs.nixlore.dev>
References: <318609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318609#issuecomment-2156804612
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I understand `_` separates the package name from the version. If you are removing the `_` this would mean that `4` is part of the package name. And not version. So I'm against this change.

What needs to be fixed here is `godot3`.

My suggestion is to rename `godot3` to `godot_3`.
