From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pandera: 0.22.1 -> 0.23.1
Date: Mon, 12 May 2025 21:51:44 +0000
Message-ID: <406581.r2834716739@nixpkgs.nixlore.dev>
In-Reply-To: <406581@nixpkgs.nixlore.dev>
References: <406581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406581#pullrequestreview-2834716739
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`wrapt` and `multimethod` are not listed (anymore?) as dependencies in the `pyproject.toml`. Can you check if they are actually needed?
