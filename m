From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qownnotes: 24.8.5 -> 24.8.6
Date: Sat, 24 Aug 2024 13:17:05 +0000
Message-ID: <336920.c2308392962@nixpkgs.nixlore.dev>
In-Reply-To: <336920@nixpkgs.nixlore.dev>
References: <336920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336920#issuecomment-2308392962
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`Botan2_INCLUDE_DIRS` is set, I would assume the same for `Botan2_FullLibraryPath`, but maybe `Botan2_LDFLAGS_OTHER` should have been `Botan2_LDFLAGS`?

https://cmake.org/cmake/help/latest/module/FindPkgConfig.html
