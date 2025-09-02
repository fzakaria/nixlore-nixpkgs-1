From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: add git signature verification
Date: Tue, 02 Sep 2025 15:31:41 +0000
Message-ID: <330457.c3245837552@nixpkgs.nixlore.dev>
In-Reply-To: <330457@nixpkgs.nixlore.dev>
References: <330457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330457#issuecomment-3245837552
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you work on getting to a clean CI bill of health? You can run many of these tests locally. See [ci/eval/README.md](https://github.com/NixOS/nixpkgs/blob/master/ci/eval/README.md) for the eval tests, which are failing, and run `nix-shell --run treefmt` in the root to format your files, also failing.
