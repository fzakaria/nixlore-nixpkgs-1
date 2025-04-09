From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot-mono: 4.4-stable -> 4.4.1-stable
Date: Wed, 09 Apr 2025 22:32:35 +0000
Message-ID: <393441.c2791125736@nixpkgs.nixlore.dev>
In-Reply-To: <393441@nixpkgs.nixlore.dev>
References: <393441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393441#issuecomment-2791125736
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Edit: I suppose we could do the latter by stripping the update script from the mono packages...

The update script seems to be working for the `godot-mono` package, removing it would be a meaningful regression for `godot-mono`.
