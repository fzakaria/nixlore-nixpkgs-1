From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copilot-cli: use `v${version}` for version (fixes bug in version checking)
Date: Fri, 22 Dec 2023 15:44:26 +0000
Message-ID: <275929.c1867830330@nixpkgs.nixlore.dev>
In-Reply-To: <275929@nixpkgs.nixlore.dev>
References: <275929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275929#issuecomment-1867830330
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`passthru.tests.version` is failing due to this change.
