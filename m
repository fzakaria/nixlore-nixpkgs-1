From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-ld: Support 32-bit portability
Date: Fri, 21 Mar 2025 17:38:59 +0000
Message-ID: <326948.c2744033461@nixpkgs.nixlore.dev>
In-Reply-To: <326948@nixpkgs.nixlore.dev>
References: <326948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326948#issuecomment-2744033461
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After using it in practice, one issue is that the library defaults don't get merged, but rather are overridden. Anyone with more experience of NixOS modules can help me?
