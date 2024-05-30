From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: guide for using `let in` vs `rec` vs `finalAttrs`
Date: Thu, 30 May 2024 09:07:42 +0000
Message-ID: <315337.c2139102845@nixpkgs.nixlore.dev>
In-Reply-To: <315337@nixpkgs.nixlore.dev>
References: <315337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315337#issuecomment-2139102845
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem with `version` specifically, I think, is that it's either easy to forget to update the hash if the rev depends on `finalAttrs.version`, or it's easy to forget to update the source altogether. Might be better to have a built-in lint/warning/assert against that in `mkDerivation`
