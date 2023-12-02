From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fend: add tests and `meta.changelog`
Date: Sat, 02 Dec 2023 14:34:45 +0000
Message-ID: <264444.c1837162505@nixpkgs.nixlore.dev>
In-Reply-To: <264444@nixpkgs.nixlore.dev>
References: <264444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264444#issuecomment-1837162505
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
expected> building '/nix/store/1s7j0irmn5417vabjnwsdz42fd69g9c8-expected.drv'
actual> building '/nix/store/1ngrwg624l7g947fsfxbdrvsdr98f9wa-actual.drv'
fend-1.3.2-test-version> building '/nix/store/yd1q3yqp8y25my831ics3j6ym46l0g6v-fend-1.3.2-test-version.drv'
equal-contents-fend-does-simple-math-and-unit-conversions> building '/nix/store/7gpagznfz28vdy2p1jw1ial2ppij3kj9-equal-contents-fend-does-simple-math-and-unit-conversions.drv'
fend-1.3.2-test-version> 1.3.2
equal-contents-fend-does-simple-math-and-unit-conversions> Checking:
equal-contents-fend-does-simple-math-and-unit-conversions> fend does simple math and unit conversions
equal-contents-fend-does-simple-math-and-unit-conversions> expected /nix/store/583zx6ll456l2q4953c86zyimnvf2gdj-expected and actual /nix/store/ff84bb1ygc5fq71h7j247k9zbplbfbsb-actual match.
equal-contents-fend-does-simple-math-and-unit-conversions> OK
```

LGTM, thanks
