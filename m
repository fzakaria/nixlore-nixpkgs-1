From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.keyring: 24.3.1 -> 25.0.0
Date: Mon, 25 Mar 2024 18:47:32 +0000
Message-ID: <298705.c2018675931@nixpkgs.nixlore.dev>
In-Reply-To: <298705@nixpkgs.nixlore.dev>
References: <298705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298705#issuecomment-2018675931
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I think it is fine for matching with the upstream `pyproject.toml`. But ultimately everything will land in `nativeBuildInputs` anyway.
