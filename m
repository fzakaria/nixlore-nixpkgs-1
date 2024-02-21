From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lomiri.morph-browser: init at 1.1.0
Date: Wed, 21 Feb 2024 21:33:26 +0000
Message-ID: <262433.c1957999110@nixpkgs.nixlore.dev>
In-Reply-To: <262433@nixpkgs.nixlore.dev>
References: <262433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262433#issuecomment-1957999110
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Times out on ARM, argh.

```
(finished: subtest: morph browser launches, in 33.29 seconds)
[...]
(finished: subtest: morph browser displays HTML, in 47.96 seconds)
[...]
subtest: morph browser localisation works
machine: waiting for Neuer Tab to appear on screen
[...]
error: building of '/nix/store/1fr4cryykf8wyrh3zbvl3zxfjf1cwl5x-vm-test-run-morph-browser-standalone.drv^out' from .drv file timed out after 3600 seconds
```

Will try to find some clearer text to OCR for…
