From: "atl-nick" <atl-nick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] corretto: fix Darwin build
Date: Tue, 20 Aug 2024 22:34:09 +0000
Message-ID: <290808.c2299873635@nixpkgs.nixlore.dev>
In-Reply-To: <290808@nixpkgs.nixlore.dev>
References: <290808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290808#issuecomment-2299873635
X-GitHub-Login: atl-nick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally, I think it would be worth considering @tricktron's [suggestion](https://github.com/NixOS/nixpkgs/pull/290808#issuecomment-1982029656) and packaging the binaries for macos. It seems like even if we can get a source build working it's likely to be flaky and a pain to maintain.
