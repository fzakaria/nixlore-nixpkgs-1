From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: winetricks: not working on WoW64 wine build, detection mechanism fails due to wrapper scripts
Date: Wed, 02 Apr 2025 13:58:17 +0000
Message-ID: <338367.c2772654064@nixpkgs.nixlore.dev>
In-Reply-To: <338367@nixpkgs.nixlore.dev>
References: <338367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338367#issuecomment-2772654064
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we can apply the commit for now https://github.com/Winetricks/winetricks/commit/1d441b422d9a9cc8b0a53fa203557957ca1adc44.patch
