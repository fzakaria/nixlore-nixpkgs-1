From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: guide for using `let in` vs `rec` vs `finalAttrs`
Date: Wed, 02 Jul 2025 08:31:40 +0000
Message-ID: <315337.c3026953543@nixpkgs.nixlore.dev>
In-Reply-To: <315337@nixpkgs.nixlore.dev>
References: <315337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315337#issuecomment-3026953543
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Considering more an more derivations are now one drive-by contribution away from being migrated to `finalAttrs`, we should write even `rec` based derivations as if they automatically respond to overrides.
