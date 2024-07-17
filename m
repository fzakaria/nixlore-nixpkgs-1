From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pinocchio: 3.0.0 -> 3.1.0
Date: Wed, 17 Jul 2024 09:39:46 +0000
Message-ID: <325214.c2232879610@nixpkgs.nixlore.dev>
In-Reply-To: <325214@nixpkgs.nixlore.dev>
References: <325214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325214#issuecomment-2232879610
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hum, nope.
```

The following tests FAILED:
         41 - test-cpp-urdf (Failed)
         44 - test-cpp-geometry-model (Failed)
         45 - test-cpp-geometry-algorithms (Failed)
         46 - test-cpp-broadphase (Failed)
         47 - test-cpp-tree-broadphase (Failed)
         48 - test-cpp-srdf (Failed)
        131 - example-cpp-geometry-models (SEGFAULT)
        135 - example-cpp-collisions (SEGFAULT)
        142 - example-py-gepetto-viewer (SEGFAULT)
        143 - example-py-build-reduced-model (SEGFAULT)
        144 - example-py-robot-wrapper-viewer (SEGFAULT)
        145 - example-py-geometry-models (SEGFAULT)
        149 - example-py-meshcat-viewer (SEGFAULT)
        150 - example-py-meshcat-viewer-dae (SEGFAULT)
        151 - example-py-collisions (SEGFAULT)
        152 - example-py-collision-with-point-clouds (SEGFAULT)
        153 - example-py-append-urdf-model-with-another-model (SEGFAULT)
        154 - example-py-simulation-contact-dynamics (SEGFAULT)
        155 - example-py-static-contact-dynamics (SEGFAULT)
