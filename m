From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ncdns
Date: Wed, 31 Jul 2024 06:16:06 +0000
Message-ID: <331188.c2259752326@nixpkgs.nixlore.dev>
In-Reply-To: <331188@nixpkgs.nixlore.dev>
References: <331188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331188#issuecomment-2259752326
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The goModules derivation can't be built since go 1.17, see https://github.com/namecoin/ncdns/issues/156#issuecomment-1290519447.
I don't think I can fix it.
