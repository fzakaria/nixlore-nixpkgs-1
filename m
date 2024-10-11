From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: libfiveStudio
Date: Fri, 11 Oct 2024 21:46:44 +0000
Message-ID: <302906.c2408161317@nixpkgs.nixlore.dev>
In-Reply-To: <302906@nixpkgs.nixlore.dev>
References: <302906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302906#issuecomment-2408161317
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe it should be renamed now?

It was "renamed" in [this commit](https://github.com/NixOS/nixpkgs/commit/3e6d7a2329974ce63c4b6ee31c30ed576d94015b). I see now that it is appearing as `ao` in the package search. The proper way to do this nowadays is to add it into `pkgs/top-level/aliases.nix`. See #347997.
