From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] imageworsener: modernize and fetch source from GitHub
Date: Mon, 08 Jul 2024 17:27:11 +0000
Message-ID: <325095.c2214772701@nixpkgs.nixlore.dev>
In-Reply-To: <325095@nixpkgs.nixlore.dev>
References: <325095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325095#issuecomment-2214772701
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed the use of `finalAttrs.pname` (although I think the `$out/share/doc` one might have actually been okay); this should be good to go now. The `changelog` definition really wants the [`meta.repository` field](https://github.com/NixOS/nixpkgs/issues/293838), but that’s in limbo.
