From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.clingo: init
Date: Sun, 21 Jul 2024 14:27:50 +0000
Message-ID: <327955.r2190344144@nixpkgs.nixlore.dev>
In-Reply-To: <327955@nixpkgs.nixlore.dev>
References: <327955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327955#pullrequestreview-2190344144
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Libraries need to consume dependencies from the package set directly, since these are parametrized for the calling python package.
