From: "speelbarrow" <speelbarrow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot: add darwin support
Date: Wed, 28 Jan 2026 17:31:59 +0000
Message-ID: <420528.c3812778969@nixpkgs.nixlore.dev>
In-Reply-To: <420528@nixpkgs.nixlore.dev>
References: <420528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420528#issuecomment-3812778969
X-GitHub-Login: speelbarrow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built d375f04 successfully using `nix-build https://github.com/corngood/nixpkgs/archive/godot-darwin.tar.gz --attr godot`, but still getting `godot_macos_editor.app` in the `Applications` directory. I see @corngood just updated the branch again, so I will build again with those changes and see what happens.
