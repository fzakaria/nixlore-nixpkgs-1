From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: guide for using `let in` vs `rec` vs `finalAttrs`
Date: Tue, 01 Jul 2025 06:46:59 +0000
Message-ID: <315337.c3022106212@nixpkgs.nixlore.dev>
In-Reply-To: <315337@nixpkgs.nixlore.dev>
References: <315337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315337#issuecomment-3022106212
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`buildGoModule` AFAICT also supports the fixed point now, so you're right in that this is more and more becoming a moot point. Still, `buildPython{Application,Package}` still don't support it so I fear that that the majority of packages still wouldn't be able to use the objectively better API. I'll update the comparison chart to maybe reflect that *some* builders support this
