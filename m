From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xwayland-satellite: init at 0.4
Date: Tue, 25 Jun 2024 18:18:16 +0000
Message-ID: <322396.r2139459627@nixpkgs.nixlore.dev>
In-Reply-To: <322396@nixpkgs.nixlore.dev>
References: <322396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322396#pullrequestreview-2139459627
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Also nix-update can be enabled using:
```nix
passthru.updateScript = nix-update-script { };
```

Normally, this is added before the `meta` attribute.
