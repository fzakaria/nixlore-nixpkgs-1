From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] authentik,authentik.outposts.{ldap,radius,proxy}: 2025.2.1 -> 2025.2.3
Date: Thu, 03 Apr 2025 10:32:30 +0000
Message-ID: <391292.c2775279523@nixpkgs.nixlore.dev>
In-Reply-To: <391292@nixpkgs.nixlore.dev>
References: <391292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391292#issuecomment-2775279523
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a hash mismatch on aarch64-linux

```
error: hash mismatch in fixed-output derivation '/nix/store/29rx29sqa7vyjxgdjy0iakn6qz396914-authentik-website-deps-2025.2.3.drv':
         specified: sha256-GIFz1ku0bS/GaWehOp2z9Te9qpWt61DQrw0LA+z/XCk=
            got:    sha256-iE0KyQS62j1P+ADmn/L7o2EKDWUiAkTfJKfFZqLgN5E=
```
