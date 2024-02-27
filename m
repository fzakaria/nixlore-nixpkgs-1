From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] novops: init at v0.12.0
Date: Tue, 27 Feb 2024 12:50:42 +0000
Message-ID: <290658.c1966476786@nixpkgs.nixlore.dev>
In-Reply-To: <290658@nixpkgs.nixlore.dev>
References: <290658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290658#issuecomment-1966476786
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in other ecosystems we've done a lot to avoid committing huge cargofiles such as pkgs/by-name/no/novops/Cargo.lock . I am not familiar with Is there any way to avoid that (like substitute paths in the lockfile instead) ? Maybe we can wait for https://github.com/jmgilman/vaultrs/pull/58 to get merged (maintainer self requested review last week).
