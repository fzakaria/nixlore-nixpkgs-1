From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh-tpm-agent: 0.7.0 -> 0.8.0
Date: Mon, 14 Apr 2025 21:12:13 +0000
Message-ID: <394097.c2803027280@nixpkgs.nixlore.dev>
In-Reply-To: <394097@nixpkgs.nixlore.dev>
References: <394097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394097#issuecomment-2803027280
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @Foxboron, I skipped those tests as I couldn't find the root cause. Unfortunately, I got stuck on another set of failing tests that aren't clear to me either.

```
ok      github.com/foxboron/ssh-tpm-agent/contrib       0.002s
--- FAIL: TestNokey (0.00s)
    keyring_test.go:37: err: no such file or directory
--- FAIL: TestRemoveKey (0.00s)
    keyring_test.go:64: we can still read the key
--- FAIL: TestNokeyThreaded (0.00s)
    threadkeyring_test.go:45: err: no such file or directory
--- FAIL: TestRemoveKeyThreaded (0.00s)
    threadkeyring_test.go:75: we can still read the key
FAIL
FAIL    github.com/foxboron/ssh-tpm-agent/internal/keyring      0.004s
```
