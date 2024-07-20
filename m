From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/appimage: support both type-1 and type-2 appimages in binfmt
Date: Sat, 20 Jul 2024 20:36:07 +0000
Message-ID: <328662.r2190056904@nixpkgs.nixlore.dev>
In-Reply-To: <328662@nixpkgs.nixlore.dev>
References: <328662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328662#pullrequestreview-2190056904
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

AFAICT the primary difference between v1 and v2 is how the embedded FHS env is stored: https://discourse.appimage.org/t/the-future-of-appimage-type-2-and-new-tools/65

So there really shouldn't be any way our tooling would break on this, right?

Diff LGTM but I'd like to see a little more testing on v1 images.

Reviewed-by: Atemu <Atemu@users.noreply.github.com>
