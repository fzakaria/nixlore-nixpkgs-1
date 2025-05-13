From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-bin: update license
Date: Tue, 13 May 2025 08:59:45 +0000
Message-ID: <385857.c2875627039@nixpkgs.nixlore.dev>
In-Reply-To: <385857@nixpkgs.nixlore.dev>
References: <385857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385857#issuecomment-2875627039
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does it allow applying `patchelf` and other tweaks?

I'm not a lawyer, so take everything I say with a grain of salt. I'm also based in the USA, so depending on where you live YMMV. Since `patchelf` only touches the RPATH of ELF binaries (and not the actual creative work, i.e. the machine code instructions), my understanding is that it's not modification of a copyrighted work and is therefore permissible. Also, this only really applies to the copyright stuff, the trademark stuff is in a much bigger gray area.
