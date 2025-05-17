From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] [Backport release-25.05] sourcehut.*: update
Date: Sat, 17 May 2025 15:41:35 +0000
Message-ID: <408022.c2888463854@nixpkgs.nixlore.dev>
In-Reply-To: <408022@nixpkgs.nixlore.dev>
References: <408022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408022#issuecomment-2888463854
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~~bash
# nix-build -A sourcehut --system x86_64-linux
/nix/store/k05sfgrv90z1d4mf8x3dqqvaxpvp7pss-python3.12-buildsrht-0.95.1
/nix/store/gsz87jfai748qgwqklq1jkcv6i1xli91-python3.12-srht-0.76.1
/nix/store/lhrz2q6904g8fa4vqfy8yxn7b32yh8bv-python3.12-gitsrht-0.88.10
/nix/store/d4d275ygxn5wn1fzlrrx270rijflj2wv-python3.12-hgsrht-0.36.1
/nix/store/n4g58bfxlnnl7fsfh6z6p1qvqprzknvr-python3.12-hubsrht-0.20.2
/nix/store/g9qwhkkglsms17v92n891q0x0l1bkzcj-python3.12-listssrht-0.62.3
/nix/store/k52nbj8nk8k53bhgbppph0p8dgq3c5hb-python3.12-mansrht-0.18.1
/nix/store/8ikg2pc3sq1rabx91nnmncphd12cibaf-python3.12-metasrht-0.72.11
/nix/store/mlqw0j3qx1d368nldwh7c1gnh9fb90ad-pagessrht-0.16.0
/nix/store/3kwi7qp00rm8px4z3ppiw647bvxhvi72-python3.12-pastesrht-0.16.1
/nix/store/8w718rm43x7z73xhw9d6vh8s4snrq67h-python3-3.12.10
/nix/store/i82anl1wlmsqdq9cp5ycdwd123jh8vhg-python3.12-todosrht-0.77.5

# nix-build -A nixosTests.sourcehut --system x86_64-linux
/nix/store/jn8qg7js620659chkmzw3lfhgbdadryq-vm-test-run-sourcehut
/nix/store/5z5pngdhnjnm1jsr833fcv4i05jwvkmy-vm-test-run-sourcehut
~~~
