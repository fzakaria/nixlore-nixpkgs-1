From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Prevent some rebuilds for future Nix reformats
Date: Fri, 12 Jul 2024 12:03:55 +0000
Message-ID: <326430.c2225438964@nixpkgs.nixlore.dev>
In-Reply-To: <326430@nixpkgs.nixlore.dev>
References: <326430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326430#issuecomment-2225438964
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> or formats Nix files in advance, so that they don't need to be changed in the treewide reformat.

This doesn't strike me as a great solution tbh. It just kicks the bucket down the road and will cause rebuilds again when the formatting rules are changed again in the future.
