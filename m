From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] addNugetDeps.fetch-deps: remove `set -u`
Date: Thu, 19 Dec 2024 17:20:47 +0000
Message-ID: <366556.c2555227973@nixpkgs.nixlore.dev>
In-Reply-To: <366556@nixpkgs.nixlore.dev>
References: <366556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366556#issuecomment-2555227973
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Considering what's in the default builder, I don't think it actually has any `set` calls:
https://github.com/NixOS/nixpkgs/blob/8f44ef090d3cd8b37c3cab082c840d9504361d3d/pkgs/stdenv/generic/default-builder.sh#L1-L4
