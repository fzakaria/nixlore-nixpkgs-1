From: "matshch" <matshch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: don't use system rm and mktemp
Date: Fri, 10 May 2024 22:36:23 +0000
Message-ID: <310195.c2105348891@nixpkgs.nixlore.dev>
In-Reply-To: <310195@nixpkgs.nixlore.dev>
References: <310195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310195#issuecomment-2105348891
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've got the same undefined reference errors on aarch64-linux on nixos-unstable with and without this PR, looks like #285016.
