From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcsclite: fix loading of libpcsclite_real.so.1
Date: Mon, 06 May 2024 16:52:04 +0000
Message-ID: <308884.c2096488668@nixpkgs.nixlore.dev>
In-Reply-To: <308884@nixpkgs.nixlore.dev>
References: <308884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308884#issuecomment-2096488668
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't suppose anyone has a good workaround until this hits unstable?

Try setting `LD_LIBRARY_PATH` to `lib.makeLibraryPath [ pcsclite ]`, but it won't work on suid binaries like sudo.
