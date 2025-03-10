From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.yaya-hedgehog: remove dependency override
Date: Mon, 10 Mar 2025 08:59:02 +0000
Message-ID: <388573.c2709857536@nixpkgs.nixlore.dev>
In-Reply-To: <388573@nixpkgs.nixlore.dev>
References: <388573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388573#issuecomment-2709857536
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package is currently broken with:
```
       > Error: Setup: Encountered missing or private dependencies:
       > hedgehog >=1.0 && <1.3 || >=1.4 && <1.5
```
but that seems independent to this change.
