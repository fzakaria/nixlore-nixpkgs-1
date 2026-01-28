From: "speelbarrow" <speelbarrow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot: add darwin support
Date: Wed, 28 Jan 2026 18:01:17 +0000
Message-ID: <420528.c3812922510@nixpkgs.nixlore.dev>
In-Reply-To: <420528@nixpkgs.nixlore.dev>
References: <420528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420528#issuecomment-3812922510
X-GitHub-Login: speelbarrow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I see @corngood just updated the branch again, so I will build again with those changes and see what happens.

Built 8105fd5 with `nix-build https://github.com/NixOS/nixpkgs/archive/8105fd5b61be76108e63b08370b2b006195b28ba.tar.gz --attr godot`, compiles and runs but still produces the app bundle `godot_macos_editor.app`.
