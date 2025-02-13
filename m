From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.kserve: fix on darwin
Date: Thu, 13 Feb 2025 20:25:21 +0000
Message-ID: <381692.c2657638966@nixpkgs.nixlore.dev>
In-Reply-To: <381692@nixpkgs.nixlore.dev>
References: <381692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381692#issuecomment-2657638966
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

kserve builds on master on x86_64-linux but breaks after this PR ( same build error as ofborg )
```
  > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED test/test_server.py::TestTFHttpServerLoadAndUnLoad::test_unload - assert <HTTPStatus.NOT_FOUND: 404> == 200
       > ============ 1 failed, 315 passed, 20 warnings in 88.38s (0:01:28) =============
       For full logs, run 'nix log /nix/store/1fkrcg3bv1q3fjmbmfh5jfdl0h5lygbh-python3.12-kserve-0.14.1.drv'.
error: 1 dependencies of derivation '/nix/store/p8l1bfpgl71vfgf7gvg1wjxgzg61h2i3-review-shell.drv' failed to build
```
