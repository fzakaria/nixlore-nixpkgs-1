From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5, qt6: use versioned QML import paths in wrappers
Date: Wed, 17 Jan 2024 20:16:03 +0000
Message-ID: <281486.c1896621550@nixpkgs.nixlore.dev>
In-Reply-To: <281486@nixpkgs.nixlore.dev>
References: <281486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281486#issuecomment-1896621550
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Qt sorts the paths internally, and in multiple places, so it's ... weird. I'm not really sure if there's a good way to reorder them.

So we can also not just symlinkJoin them?
