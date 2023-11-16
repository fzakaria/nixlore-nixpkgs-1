From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hoppscotch: init at 23.12.1
Date: Thu, 16 Nov 2023 10:06:52 +0000
Message-ID: <267858.c1814138120@nixpkgs.nixlore.dev>
In-Reply-To: <267858@nixpkgs.nixlore.dev>
References: <267858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267858#issuecomment-1814138120
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Marked as a draft since upstream has a bug that needs to be resolved.

Note: I've put the package in `bin.nix` instead of `default.nix` to make way for this to be packaged from source later down the line. It's still called `hoppscotch` and not `hoppscotch-bin` in `all-packages.nix` since the source version doesn't exist yet; once it does, both alternatives should exist.

If there's anything wrong/unconventional with this approach, I'm fine with changing my PR structure.
