From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefly-iii-data-importer: 1.5.5 -> 1.5.6
Date: Sun, 15 Sep 2024 13:14:44 +0000
Message-ID: <341746.c2351588410@nixpkgs.nixlore.dev>
In-Reply-To: <341746@nixpkgs.nixlore.dev>
References: <341746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341746#issuecomment-2351588410
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After bisecting this Repo, the PR that broke this seems to be #340072 which updated `php.packages.composer`.
