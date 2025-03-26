From: "acuteaangle" <acuteaangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qr-backup: init at 1.1.4
Date: Wed, 26 Mar 2025 05:43:15 +0000
Message-ID: <392426.c2753305501@nixpkgs.nixlore.dev>
In-Reply-To: <392426@nixpkgs.nixlore.dev>
References: <392426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392426#issuecomment-2753305501
X-GitHub-Login: acuteaangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In qr-backup, someone kindly donated https://github.com/za3k/qr-backup/blob/master/installers/flake.nix and the lock. Can those be safely deleted now?

I recommend dropping it once this PR is merged—this PR is unaffected by that, and I don’t know of any reason to keep maintaining the flake upstream.
