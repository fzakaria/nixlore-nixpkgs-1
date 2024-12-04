From: "genga898" <genga898@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dclock: init at 0.1.0
Date: Wed, 04 Dec 2024 09:33:23 +0000
Message-ID: <361576.r2477846730@nixpkgs.nixlore.dev>
In-Reply-To: <361576@nixpkgs.nixlore.dev>
References: <361576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361576#pullrequestreview-2477846730
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```nix
description = "Decimal clock that breaks your day into a 1000 decimal minutes";
  homepage = "https://github.com/travgm/dclock";
  license = lib.licenses.mit;
  maintainers = with lib.maintainers; [ travgm ];
  mainProgram = "dclock";
```

It should be wrapped under the meta attribute 
```nix
meta = {
      description = "Decimal clock that breaks your day into a 1000 decimal minutes";
      homepage = "https://github.com/travgm/dclock";
      license = lib.licenses.mit;
      maintainers = with lib.maintainers; [ travgm ];
      mainProgram = "dclock";
}
```
