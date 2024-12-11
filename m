From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-24.11] kanidm: multi-version support, including 1.3
Date: Wed, 11 Dec 2024 04:45:10 +0000
Message-ID: <364105.c2533621452@nixpkgs.nixlore.dev>
In-Reply-To: <364105@nixpkgs.nixlore.dev>
References: <364105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364105#issuecomment-2533621452
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
~/git/nixpkgs push-rurwmtqnslxq 17m 56s
❯ NIXPKGS_ALLOW_UNFREE=1 nom-build -A kanidm.passthru.tests.kanidm -A kanidm_1_3.passthru.tests.kanidm
Finished at 23:34:32 after 20s
/nix/store/a4j6g45gq2gdyd71jpniwx66lfb7gfw6-vm-test-run-kanidm
/nix/store/a4j6g45gq2gdyd71jpniwx66lfb7gfw6-vm-test-run-kanidm
```
