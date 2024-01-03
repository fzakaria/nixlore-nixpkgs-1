From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.codeium-nvim: use the correct version of codeium
Date: Wed, 03 Jan 2024 14:46:26 +0000
Message-ID: <278495.c1875488100@nixpkgs.nixlore.dev>
In-Reply-To: <278495@nixpkgs.nixlore.dev>
References: <278495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278495#issuecomment-1875488100
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe, instead of using directly `${codeiumVersion}` in the `checkPhase`, I could do something like
`${codeium'}/bin/codeium_language_server --stamp` (and get the version from there.
