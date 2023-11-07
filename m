From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.seaborn: 0.13.0rc0 -> 0.13.0
Date: Tue, 07 Nov 2023 09:40:51 +0000
Message-ID: <266024.c1798141855@nixpkgs.nixlore.dev>
In-Reply-To: <266024@nixpkgs.nixlore.dev>
References: <266024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266024#issuecomment-1798141855
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 266024` at f7c2f4f9 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  20 packages marked as broken and skipped:

- python310Packages.graspologic
- python310Packages.qiskit
- python310Packages.qiskit-aer
- python310Packages.qiskit-finance
- python310Packages.qiskit-ibmq-provider
- python310Packages.qiskit-ignis
- python310Packages.qiskit-machine-learning
- python310Packages.qiskit-nature
- python310Packages.qiskit-optimization
- python310Packages.qiskit-terra
- python311Packages.graspologic
- python311Packages.qiskit
- python311Packages.qiskit-aer
- python311Packages.qiskit-finance
- python311Packages.qiskit-ibmq-provider
- python311Packages.qiskit-ignis
- python311Packages.qiskit-machine-learning
- python311Packages.qiskit-nature
- python311Packages.qiskit-optimization
- python311Packages.qiskit-terra

  8 packages failed to build:

- python310Packages.fuzzytm
- python310Packages.hyppo <https://gist.github.com/natsukium/a2c22c682b3ba58ce1c601068402a026>
- python310Packages.pyfume
- python310Packages.simpful <https://gist.github.com/natsukium/1af74ef6a7c59658ba3eadc73be252bf>
- python311Packages.fuzzytm
- python311Packages.hyppo <https://gist.github.com/natsukium/2d6964300a7b9b6a01b0cf878cc35a66>
- python311Packages.pyfume
- python311Packages.simpful <https://gist.github.com/natsukium/4149de7ecda8f0aff69d905532a6cf99>

  16 packages built successfully:

- python310Packages.boxx
- python310Packages.bpycv
- python310Packages.n3fit
- python310Packages.pycm
- python310Packages.scikit-posthocs
- python310Packages.seaborn
- python310Packages.tsfresh
- python310Packages.validphys2
- python310Packages.zcs
- python311Packages.n3fit
- python311Packages.pycm
- python311Packages.scikit-posthocs
- python311Packages.seaborn
- python311Packages.tsfresh
- validphys2 (python311Packages.validphys2)
- visidata

--------

Result of `nixpkgs-review pr 266024` at f7c2f4f9 run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  25 packages marked as broken and skipped:

- python310Packages.graspologic
- python310Packages.n3fit
- python310Packages.qiskit
- python310Packages.qiskit-aer
- python310Packages.qiskit-finance
- python310Packages.qiskit-ibmq-provider
- python310Packages.qiskit-ignis
- python310Packages.qiskit-machine-learning
- python310Packages.qiskit-nature
- python310Packages.qiskit-optimization
- python310Packages.qiskit-terra
- python310Packages.validphys2
- python311Packages.graspologic
- python311Packages.n3fit
- python311Packages.qiskit
- python311Packages.qiskit-aer
- python311Packages.qiskit-finance
- python311Packages.qiskit-ibmq-provider
- python311Packages.qiskit-ignis
- python311Packages.qiskit-machine-learning
- python311Packages.qiskit-nature
- python311Packages.qiskit-optimization
- python311Packages.qiskit-terra
- python311Packages.validphys2
- validphys2

  13 packages failed to build:

- python310Packages.fuzzytm
- python310Packages.hyppo <https://gist.github.com/natsukium/61a4419b82f2406022684e23c099a822>
- python310Packages.pycm <https://gist.github.com/natsukium/29ca0427aac488182eb74693471f4184>
- python310Packages.pyfume
- python310Packages.simpful <https://gist.github.com/natsukium/8f09d5718b09b95fb18f81d2ec83aaa7>
- python310Packages.tsfresh <https://gist.github.com/natsukium/83ec49f7055b65bb3419e3831fe671fe>
- python311Packages.fuzzytm
- python311Packages.hyppo <https://gist.github.com/natsukium/fda0f2a5d374736ceef81f66b6183abf>
- python311Packages.pycm <https://gist.github.com/natsukium/33e86be5266f2258118c0aa4fcc10501>
- python311Packages.pyfume
- python311Packages.simpful <https://gist.github.com/natsukium/3eff89b02d0d38a3f7b919f45b244d1d>
- python311Packages.tsfresh <https://gist.github.com/natsukium/eb4b5c707f37da887fd3a4eb3ceddbb5>
- visidata <https://gist.github.com/natsukium/3d71c6fb27e8beabaf826ae9f98e055f>

  4 packages built successfully:

- python310Packages.scikit-posthocs
- python310Packages.seaborn
- python311Packages.scikit-posthocs
- python311Packages.seaborn
