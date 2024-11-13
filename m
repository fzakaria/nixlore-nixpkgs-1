From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wsysmon: remove procps dep and dynamically link spdlog
Date: Wed, 13 Nov 2024 22:38:04 +0000
Message-ID: <343608.c2474964557@nixpkgs.nixlore.dev>
In-Reply-To: <343608@nixpkgs.nixlore.dev>
References: <343608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343608#issuecomment-2474964557
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like `procps` got bumped to the `4.*` version which no longer has the headers on the same place. However it turns out it `procps` was not actually a dependency anymore, just some leftover.
See https://github.com/SlyFabi/WSysMon/commit/c2b362201e5c535c81902cfb71a71bcfbab0b0ed
