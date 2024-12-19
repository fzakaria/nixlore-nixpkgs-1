From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {wrapGAppsHook, patchShebangs}: fix issues with set -u
Date: Thu, 19 Dec 2024 14:16:40 +0000
Message-ID: <366553.c2554240969@nixpkgs.nixlore.dev>
In-Reply-To: <366553@nixpkgs.nixlore.dev>
References: <366553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366553#issuecomment-2554240969
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately this causes rebuilds for 50+k packages so I had to point it at `staging`, even though it should've been a no-op change.

For faster fixing of `fetch-deps`, I'll be making a separate PR that just removes the `set -u`.
