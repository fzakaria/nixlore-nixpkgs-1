From: "isiko" <isiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fprintd (tests timeout)
Date: Sun, 31 Mar 2024 21:21:10 +0000
Message-ID: <299111.c2028907852@nixpkgs.nixlore.dev>
In-Reply-To: <299111@nixpkgs.nixlore.dev>
References: <299111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299111#issuecomment-2028907852
X-GitHub-Login: isiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @isiko it's in unstable

I'm on unstable and it just failed to build for me...

```
error: builder for '/nix/store/5j0b7wia9iz6m5cs57851aqzllxf3hni-fprintd-1.94.2.drv' failed with exit code 4;
       last 10 log lines:
       > 513/513 fprintd:+test_fprintd_utils+TestFprintdUtilsVerify / TestFprintdUtilsVerify.test_fprintd_verify_script                                                                                          OK             10.34s
       >
       > Ok:                 509
       > Expected Fail:      0
       > Fail:               1
       > Unexpected Pass:    0
       > Skipped:            0
       > Timeout:            3
       >
       > Full log written to /build/source/build/meson-logs/testlog.txt
       For full logs, run 'nix log /nix/store/5j0b7wia9iz6m5cs57851aqzllxf3hni-fprintd-1.94.2.drv'.
```

EDIT: Added a comment in #298491
