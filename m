From: "josephst" <josephst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] recyclarr: 7.2.1 -> 7.2.3
Date: Mon, 02 Sep 2024 18:45:46 +0000
Message-ID: <328437.c2325198958@nixpkgs.nixlore.dev>
In-Reply-To: <328437@nixpkgs.nixlore.dev>
References: <328437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328437#issuecomment-2325198958
X-GitHub-Login: josephst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, can't auto-merge though because `deps.nix` is not formatted by nixfmt. Given that this is an automatically generated file as part of `buildDotnetModule` I don't think it needs to be formatted.
