From: "sss123next" <sss123next@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Django
Date: Tue, 12 Mar 2024 21:36:07 +0000
Message-ID: <288280.c1992627490@nixpkgs.nixlore.dev>
In-Reply-To: <288280@nixpkgs.nixlore.dev>
References: <288280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288280#issuecomment-1992627490
X-GitHub-Login: sss123next
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

most probably problem caused by hardware configuration, in log i see this:
```
Running phase: installCheckPhase
/build/Django-4.2.11/tests /build/Django-4.2.11
Testing against Django installed in '/nix/store/nic67ay21dbd5qv226bp8jj2w7n0kvl9-python3.11-Django-4.2.11/lib/python3.11/site-packages/django' with up to 128 processes
Found 16335 test(s).
```

i do not think it bound to specific revision, problem still happening right now on current 23.11 revision
