From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nvidia: various fixes
Date: Thu, 29 Aug 2024 20:04:40 +0000
Message-ID: <337289.c2318850362@nixpkgs.nixlore.dev>
In-Reply-To: <337289@nixpkgs.nixlore.dev>
References: <337289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337289#issuecomment-2318850362
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Doing a new installation doesn't mean that your PC is new.

That's why I propose to add `preferOpen` flag to the package, only newest drivers, which have the same supported hardware list (If I recall correctly) will default to open versions.
