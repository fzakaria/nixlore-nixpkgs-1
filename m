From: "adamtulinius" <adamtulinius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] godot_4{,-mono}: 4.3-stable -> 4.4-stable
Date: Wed, 05 Mar 2025 14:37:11 +0000
Message-ID: <387031.c2701130451@nixpkgs.nixlore.dev>
In-Reply-To: <387031@nixpkgs.nixlore.dev>
References: <387031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387031#issuecomment-2701130451
X-GitHub-Login: adamtulinius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe `godot_4-export-templates` is supposed to be updated in tandem with `godot_4`, as it references `godot_4.version` in its construction

Since godot are introducing breaking changes on minor releases (see https://docs.godotengine.org/en/4.4/tutorials/migrating/upgrading_to_godot_4.4.html#breaking-changes), maybe the export templates needs to exist in multiple minor versions as well in nixpkgs?
