From: "IlyaNiklyaev" <IlyaNiklyaev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: don't use system rm and mktemp
Date: Sat, 11 May 2024 16:30:56 +0000
Message-ID: <310195.c2105947697@nixpkgs.nixlore.dev>
In-Reply-To: <310195@nixpkgs.nixlore.dev>
References: <310195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310195#issuecomment-2105947697
X-GitHub-Login: IlyaNiklyaev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've got the same undefined reference errors on aarch64-linux on nixos-unstable with and without this PR, looks like #285016.

Oops, I mean `aarch64-linux` here, not `aarch64-darwin` :( https://github.com/NixOS/nixpkgs/pull/310195#issuecomment-2105215370
