From: "Mx2uller" <Mx2uller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sview: init at 20_08
Date: Sun, 27 Oct 2024 16:13:31 +0000
Message-ID: <344922.r2397584548@nixpkgs.nixlore.dev>
In-Reply-To: <344922@nixpkgs.nixlore.dev>
References: <344922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344922#pullrequestreview-2397584548
X-GitHub-Login: Mx2uller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I made changes like you  suggested. Initially I did have `buildInputs ` but tried to build package without it, and it built successfully and run. For some reason everything in `nativeBuildInputs` stays alive in nix store, even after `gc`.
