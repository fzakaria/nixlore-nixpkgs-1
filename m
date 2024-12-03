From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/41] nixos-rebuild-ng: implement the remaining missing features
Date: Tue, 03 Dec 2024 12:20:00 +0000
Message-ID: <360215.c2514411179@nixpkgs.nixlore.dev>
In-Reply-To: <360215@nixpkgs.nixlore.dev>
References: <360215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360215#issuecomment-2514411179
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  I noticed that currently when doing build or test the profile gets registered, which I don't think is correct. Especially for build.

Thanks @r-vdp, had to change the patch to make sure that it will only be executed in the non-rollback case but looks good to me.
