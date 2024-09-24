From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: qemu
Date: Tue, 24 Sep 2024 13:43:18 +0000
Message-ID: <344013.c2371318385@nixpkgs.nixlore.dev>
In-Reply-To: <344013@nixpkgs.nixlore.dev>
References: <344013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344013#issuecomment-2371318385
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That may be correct, but your `flakelight-darwin` does not follow your `flakelight` either.
It is just what was there at the time they generated `flake.lock`.
