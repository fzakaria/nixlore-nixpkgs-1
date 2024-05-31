From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pciutils: 3.12.0 -> 3.13.0
Date: Fri, 31 May 2024 08:51:41 +0000
Message-ID: <316079.c2141529112@nixpkgs.nixlore.dev>
In-Reply-To: <316079@nixpkgs.nixlore.dev>
References: <316079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316079#issuecomment-2141529112
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, `3.13.0` did not get the tarballs yet. Tarballs advertised in https://github.com/pciutils/pciutils/blob/master/README#L124 are not consistent across locations: some have `.gz`, some have `.xz`. I wondered if we should use the tag directly instead.
