From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot-mono: 4.4-stable -> 4.4.1-stable
Date: Thu, 27 Mar 2025 18:55:25 +0000
Message-ID: <393441.c2759113785@nixpkgs.nixlore.dev>
In-Reply-To: <393441@nixpkgs.nixlore.dev>
References: <393441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393441#issuecomment-2759113785
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it's both.  Really it should be `godot{,-mono}`, but I'm not sure if we can convince the update bot to do that?

Even if we could get it to pick `godot` over `godot-mono` that would probably be an improvement.

Edit: I suppose we could do the latter by stripping the update script from the mono packages...
