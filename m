From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pipewire: add pipewire config
Date: Fri, 15 Dec 2023 08:21:08 +0000
Message-ID: <272534.c1857466755@nixpkgs.nixlore.dev>
In-Reply-To: <272534@nixpkgs.nixlore.dev>
References: <272534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272534#issuecomment-1857466755
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I started on that so that the default elements in an array can be modified, which is not possible with pipewires config merge according to the pipewire wiki.

> Note!! Properties will override the previous ones, array entries will be appended. It is not possible yet to change
or remove existing array entries. This only applied to the first level objects, arrays in properties will be overwritten as usual.

From https://gitlab.freedesktop.org/pipewire/pipewire/-/wikis/Config-PipeWire
