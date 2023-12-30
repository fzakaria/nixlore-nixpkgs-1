From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: godot3-mono.nugetSource.meta (and maybe others?): error: infinite recursion encountered
Date: Sat, 30 Dec 2023 00:11:19 +0000
Message-ID: <277628.c1872400081@nixpkgs.nixlore.dev>
In-Reply-To: <277628@nixpkgs.nixlore.dev>
References: <277628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277628#issuecomment-1872400081
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that could have regressed in https://github.com/NixOS/nixpkgs/commit/5ef866783f04770bb0cc088075eb090627a4f7d4

I think this is because we are merging nuget-source.meta into meta and that into nuget-source.

But I am not sure how fix this properly.
