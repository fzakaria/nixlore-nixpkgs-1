From: "ethorsoe" <ethorsoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/test-driver: fix mypy errors after staging-next merge
Date: Wed, 13 Mar 2024 09:22:25 +0000
Message-ID: <294269.c1993901589@nixpkgs.nixlore.dev>
In-Reply-To: <294269@nixpkgs.nixlore.dev>
References: <294269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294269#issuecomment-1993901589
X-GitHub-Login: ethorsoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still get this error, was this pr. supposed to fix exactly this mode of failure?
```
Running phase: installCheckPhase
## run mypy
test_driver/logger.py:22: error: Call to untyped function "startDocument" in typed context  [no-untyped-call]
test_driver/logger.py:23: error: Call to untyped function "startElement" in typed context  [no-untyped-call]
test_driver/logger.py:32: error: Call to untyped function "endElement" in typed context  [no-untyped-call]
test_driver/logger.py:33: error: Call to untyped function "endDocument" in typed context  [no-untyped-call]
test_driver/logger.py:45: error: Call to untyped function "startElement" in typed context  [no-untyped-call]
test_driver/logger.py:46: error: Call to untyped function "characters" in typed context  [no-untyped-call]
test_driver/logger.py:47: error: Call to untyped function "endElement" in typed context  [no-untyped-call]
test_driver/logger.py:90: error: Call to untyped function "startElement" in typed context  [no-untyped-call]
test_driver/logger.py:91: error: Call to untyped function "startElement" in typed context  [no-untyped-call]
test_driver/logger.py:92: error: Call to untyped function "characters" in typed context  [no-untyped-call]
test_driver/logger.py:93: error: Call to untyped function "endElement" in typed context  [no-untyped-call]
test_driver/logger.py:102: error: Call to untyped function "endElement" in typed context  [no-untyped-call]
Found 12 errors in 1 file (checked 8 source files)
```
