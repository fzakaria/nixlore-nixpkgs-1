From: "Daniel-Giszpenc" <Daniel-Giszpenc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] godot4-mono: init at 4.2.1
Date: Mon, 27 May 2024 11:50:39 +0000
Message-ID: <285941.c2133313079@nixpkgs.nixlore.dev>
In-Reply-To: <285941@nixpkgs.nixlore.dev>
References: <285941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285941#issuecomment-2133313079
X-GitHub-Login: Daniel-Giszpenc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm wondering why this pkg requires the dotnetsdk pkg to exist separately on the system considering godot3_mono did not need this (at least to open a project without crashing). I'm thinking this pkg result makes more sense as I could theoretically have different dotnet version in different directories courtesy flakes and this pkg may be more strict about the dependency checking, just curious.
Also I needed to change the final icon names in the install phase from godot.fileExt to godot_icon.fileExt in order to have both this and godot_4 (non mono godot4 build) coexist on my system without a collision.
