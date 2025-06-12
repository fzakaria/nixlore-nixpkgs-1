From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpv-handler: init at 0.3.16
Date: Thu, 12 Jun 2025 06:03:19 +0000
Message-ID: <414920.r2919642174@nixpkgs.nixlore.dev>
In-Reply-To: <414920@nixpkgs.nixlore.dev>
References: <414920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414920#pullrequestreview-2919642174
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What about adding an `updateScript`?
```nix
passthru.updateScript = nix-update-script { };
```
