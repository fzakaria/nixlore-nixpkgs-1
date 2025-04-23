From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] schemat: init at 0.4.0
Date: Wed, 23 Apr 2025 15:38:33 +0000
Message-ID: <401101.r2787789583@nixpkgs.nixlore.dev>
In-Reply-To: <401101@nixpkgs.nixlore.dev>
References: <401101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401101#pullrequestreview-2787789583
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I confirmed that the package builds on `x86_64-linux` and `aarch64-linux` and that the resulting binaries can be run. The package outputs look clean.

The specified licence is consistent with the licence file in the upstream repository.

The package itself is clean and conforms to current conventions. One could consider providing an explicit update script (`passthru.updateScript = nix-update-script { };`).

Reviewed-by: illdefined <illdefined@users.noreply.github.com>
