From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xgboost: 2.0.3 -> 2.1.4
Date: Tue, 04 Mar 2025 09:07:04 +0000
Message-ID: <386437.c2696737297@nixpkgs.nixlore.dev>
In-Reply-To: <386437@nixpkgs.nixlore.dev>
References: <386437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386437#issuecomment-2696737297
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tested the python package without CUDA (I don't have an Nvidia GPU) and it works as expected. It'd be good if someone can check if CUDA support still works.

Could you post a script to test this? I tried to set up a shell with your updated xgboost ad python312Packages.xgboost but when trying https://github.com/dmlc/xgboost/blob/master/demo/gpu_acceleration/tree_shap.py I get 
```
/nix/store/vdag0qp20cp9f8i8p5kmwaf19wbsaji3-python3.12-xgboost-2.1.4/lib/python3.12/site-packages/xgboost/core.py:158: UserWarning: [10:04:18] WARNING: /build/source/src/context.cc:196: XGBoost is not compiled with CUDA support.
```

I guess python312Packages.xgboost doesn't pick up the updated one?
