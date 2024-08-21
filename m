From: "TheAwesome98-Real" <TheAwesome98-Real@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `boot.tmp.cleanOnBoot` is `false` by default, whereas user expectation is that NixOS cleans on boot (`true`).
Date: Wed, 21 Aug 2024 15:23:32 +0000
Message-ID: <336089.c2302365946@nixpkgs.nixlore.dev>
In-Reply-To: <336089@nixpkgs.nixlore.dev>
References: <336089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336089#issuecomment-2302365946
X-GitHub-Login: TheAwesome98-Real
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

technically the user would expect /tmp to actually be a tmpfs, but this isn't a great idea on nixos since nix uses it for temporary files and can break if the tmpfs runs out of space
