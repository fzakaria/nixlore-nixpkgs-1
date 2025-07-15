From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] blender: 4.4 -> 4.5
Date: Tue, 15 Jul 2025 13:20:30 +0000
Message-ID: <415996.c3073580055@nixpkgs.nixlore.dev>
In-Reply-To: <415996@nixpkgs.nixlore.dev>
References: <415996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415996#issuecomment-3073580055
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [Blender 4.5 is the last version to support x86_64-darwin upstream](https://devtalk.blender.org/t/deprecation-and-removal-of-macos-intel-builds-in-blender-5-0/38835), so it may be worth just dropping support for that platform in Nixpkgs if it’s too much trouble to fix it.

I agree. It is sad, but if upstream does not support it any longer, we should not even try to support it either.
