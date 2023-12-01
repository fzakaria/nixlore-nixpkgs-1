From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cirq-core: fix build on aarch64
Date: Fri, 01 Dec 2023 05:05:25 +0000
Message-ID: <269945.r1759016228@nixpkgs.nixlore.dev>
In-Reply-To: <269945@nixpkgs.nixlore.dev>
References: <269945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269945#pullrequestreview-1759016228
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wonder why the new test is failing,  does it fail for linux aarch64 too?

stim failure is unrelated:
```
FAILED glue/zx/stimzx/_text_diagram_parsing_test.py::test_from_text_diagram - AttributeError: module 'networkx' has no attribute 'testing'
```
Result of `nixpkgs-review pr 269945` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python310Packages.stim
- python310Packages.stim.dist
- python311Packages.stim
- python311Packages.stim.dist

  36 packages built:

- python310Packages.cirq
- python310Packages.cirq-aqt
- python310Packages.cirq-aqt.dist
- python310Packages.cirq-core
- python310Packages.cirq-core.dist
- python310Packages.cirq-ft
- python310Packages.cirq-ft.dist
- python310Packages.cirq-google
- python310Packages.cirq-google.dist
- python310Packages.cirq-ionq
- python310Packages.cirq-ionq.dist
- python310Packages.cirq-pasqal
- python310Packages.cirq-pasqal.dist
- python310Packages.cirq-rigetti
- python310Packages.cirq-rigetti.dist
- python310Packages.cirq-web
- python310Packages.cirq-web.dist
- python310Packages.cirq.dist
- python311Packages.cirq
- python311Packages.cirq-aqt
- python311Packages.cirq-aqt.dist
- python311Packages.cirq-core
- python311Packages.cirq-core.dist
- python311Packages.cirq-ft
- python311Packages.cirq-ft.dist
- python311Packages.cirq-google
- python311Packages.cirq-google.dist
- python311Packages.cirq-ionq
- python311Packages.cirq-ionq.dist
- python311Packages.cirq-pasqal
- python311Packages.cirq-pasqal.dist
- python311Packages.cirq-rigetti
- python311Packages.cirq-rigetti.dist
- python311Packages.cirq-web
- python311Packages.cirq-web.dist
- python311Packages.cirq.dist

<hr>

Result of `nixpkgs-review pr 269945` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python310Packages.stim
- python310Packages.stim.dist
- python311Packages.stim
- python311Packages.stim.dist

  36 packages built:

- python310Packages.cirq
- python310Packages.cirq-aqt
- python310Packages.cirq-aqt.dist
- python310Packages.cirq-core
- python310Packages.cirq-core.dist
- python310Packages.cirq-ft
- python310Packages.cirq-ft.dist
- python310Packages.cirq-google
- python310Packages.cirq-google.dist
- python310Packages.cirq-ionq
- python310Packages.cirq-ionq.dist
- python310Packages.cirq-pasqal
- python310Packages.cirq-pasqal.dist
- python310Packages.cirq-rigetti
- python310Packages.cirq-rigetti.dist
- python310Packages.cirq-web
- python310Packages.cirq-web.dist
- python310Packages.cirq.dist
- python311Packages.cirq
- python311Packages.cirq-aqt
- python311Packages.cirq-aqt.dist
- python311Packages.cirq-core
- python311Packages.cirq-core.dist
- python311Packages.cirq-ft
- python311Packages.cirq-ft.dist
- python311Packages.cirq-google
- python311Packages.cirq-google.dist
- python311Packages.cirq-ionq
- python311Packages.cirq-ionq.dist
- python311Packages.cirq-pasqal
- python311Packages.cirq-pasqal.dist
- python311Packages.cirq-rigetti
- python311Packages.cirq-rigetti.dist
- python311Packages.cirq-web
- python311Packages.cirq-web.dist
- python311Packages.cirq.dist
