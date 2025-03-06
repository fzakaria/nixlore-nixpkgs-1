From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xgboost: 2.0.3 -> 2.1.4
Date: Thu, 06 Mar 2025 15:41:41 +0000
Message-ID: <386437.c2704216112@nixpkgs.nixlore.dev>
In-Reply-To: <386437@nixpkgs.nixlore.dev>
References: <386437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386437#issuecomment-2704216112
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I tried it, and this is what I get:
```
/nix/store/d1g8lcy865d6pvwkilkh7lgs1a13xg92-python3-3.12.9-env/lib/python3.12/site-packages/xgboost/core.py:158: UserWarning: [16:41:03] WARNING: /build/source/src/context.cc:43: No visible GPU is found, setting device to CPU.
  warnings.warn(smsg, UserWarning)
/nix/store/d1g8lcy865d6pvwkilkh7lgs1a13xg92-python3-3.12.9-env/lib/python3.12/site-packages/xgboost/core.py:158: UserWarning: [16:41:03] WARNING: /build/source/src/context.cc:196: XGBoost is not compiled with CUDA support.
  warnings.warn(smsg, UserWarning)
<xgboost.core.Booster object at 0x7f9075fbb050>
```
btw, I'm on non-Nixos linux, if that matters
