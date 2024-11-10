From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libiconv: fix android cross-compile
Date: Sun, 10 Nov 2024 17:47:28 +0000
Message-ID: <354895.c2466824217@nixpkgs.nixlore.dev>
In-Reply-To: <354895@nixpkgs.nixlore.dev>
References: <354895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354895#issuecomment-2466824217
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh looks like this causes a mass rebuild since non-bionic builds now get an empty list for `hardeningDisable` instead of a missing attribute?
Should this target staging or do some condition attrset merge/update ?
