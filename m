From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinzel: init at 0-unstable-2020-07-22
Date: Thu, 13 Jun 2024 07:26:12 +0000
Message-ID: <318987.r2114926784@nixpkgs.nixlore.dev>
In-Reply-To: <318987@nixpkgs.nixlore.dev>
References: <318987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318987#pullrequestreview-2114926784
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Just one tiny nitpick. Also would be nice to add an update script via `nix-update-script`

```nix
  passthru.updateScript = nix-update-script {
    extraArgs = [ "--version=branch" ];
  }
```
