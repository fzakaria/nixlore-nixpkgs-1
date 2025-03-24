From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flexget: add libtorrent dependency
Date: Mon, 24 Mar 2025 00:30:35 +0000
Message-ID: <391999.c2746587052@nixpkgs.nixlore.dev>
In-Reply-To: <391999@nixpkgs.nixlore.dev>
References: <391999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391999#issuecomment-2746587052
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should we maybe migrate inputs to the [`optional-dependencies` attribute](https://nixos.org/manual/nixpkgs/stable/#python-optional-dependencies)? Upstream lists a few of them https://github.com/Flexget/Flexget/blob/944f70151a6d2f3ab254543a6264308ad184ccf2/pyproject.toml#L54-L83
