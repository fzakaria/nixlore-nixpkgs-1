From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] when: init at 1.1.45
Date: Mon, 20 Nov 2023 19:12:34 +0000
Message-ID: <268055.r1740533077@nixpkgs.nixlore.dev>
In-Reply-To: <268055@nixpkgs.nixlore.dev>
References: <268055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268055#pullrequestreview-1740533077
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Would you consider moving the derivation from `pkgs/applications/misc/when/default.nix` to `pkgs/by-name/wh/when/package.nix`?
This way you can remove the change to `pkgs/top-level/all-packages.nix`, because the derivation is detected automatically in that folder.
