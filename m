From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] minizip-ng: 4.0.9 -> 4.1.0
Date: Thu, 05 Jun 2025 20:06:38 +0000
Message-ID: <406607.c2945998430@nixpkgs.nixlore.dev>
In-Reply-To: <406607@nixpkgs.nixlore.dev>
References: <406607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406607#issuecomment-2945998430
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

opencolorio's tests fail with

```
======================================================================
ERROR: test_extract_config_and_compare_to_original (OCIOZArchiveTest.ArchiveAndExtractComparison.test_extract_config_and_compare_to_original)
Extract an OCIOZ archive that came from config X and create a new Config object Y with it,
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/source/tests/python/OCIOZArchiveTest.py", line 395, in test_extract_config_and_compare_to_original
    new_proc = new_config.getProcessor("plain_lut1_cs", "shot1_lut1_cs")
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
PyOpenColorIO.PyOpenColorIO.ExceptionMissingFile: The specified file reference 'shot1/lut1.clf' could not be located. The following attempts were made: '/build/tmprkhiq618/shot4/shot1/lut1.clf' : '/build/tmprkhiq618/shot1/shot1/lut1.clf' : '/build/tmprkhiq618/shot2/shot1/lut1.clf' : '/build/tmprkhiq618/shot3/shot1/lut1.clf' : '/build/tmprkhiq618/shot3/subdir/shot1/lut1.clf' : '/build/tmprkhiq618/shot1/lut1.clf'.

----------------------------------------------------------------------
```
