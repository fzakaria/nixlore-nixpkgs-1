From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] podman: backport removing incomplete layers fix
Date: Tue, 24 Dec 2024 08:01:39 +0000
Message-ID: <367629.c2560802726@nixpkgs.nixlore.dev>
In-Reply-To: <367629@nixpkgs.nixlore.dev>
References: <367629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367629#issuecomment-2560802726
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-build -A podman.tests
/nix/store/3m1vjlkjymw8cmrvvg5nfpjjy15lmr4g-vm-test-run-oci-containers-podman
/nix/store/jxi5fa74hliq0yc602ylp56x6irvnd11-vm-test-run-podman
/nix/store/991y1paxamplh65q29vw83k4jqgcp7ra-vm-test-run-podman-tls-ghostunnel
/nix/store/fkqjlli8x5q5x59vi755faqicdpgxnjm-podman-5.3.1-test-version
```
