From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Upgrading beanhub-cli
Date: Fri, 31 Jan 2025 00:24:44 +0000
Message-ID: <375145.r2585383647@nixpkgs.nixlore.dev>
In-Reply-To: <375145@nixpkgs.nixlore.dev>
References: <375145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375145#pullrequestreview-2585383647
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pydantic-core` and `pytz` should be dropped from `dependencies`, also missing a dependency `beanhub-extract`
