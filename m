From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nox: Remove optional dependencies from testing
Date: Sun, 22 Dec 2024 03:30:47 +0000
Message-ID: <363779.c2558316592@nixpkgs.nixlore.dev>
In-Reply-To: <363779@nixpkgs.nixlore.dev>
References: <363779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363779#issuecomment-2558316592
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It is correct though that due to nox's dependency on uv, changing uv causes a change to nox. Could you explain a bit better what is your motivation? You want to be able to change which package and not go through staging? It seems you have managed to not go through staging in this PR..

Uv has an artificially inflated rebuild count because it's added where it's not even needed/used.
I want `uv` updates to be as fast/smooth as possible.
