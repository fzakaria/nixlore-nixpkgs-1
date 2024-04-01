From: "isiko" <isiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fprintd: skip PAM related checks as they are timing out
Date: Mon, 01 Apr 2024 20:13:47 +0000
Message-ID: <298491.c2030482502@nixpkgs.nixlore.dev>
In-Reply-To: <298491@nixpkgs.nixlore.dev>
References: <298491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298491#issuecomment-2030482502
X-GitHub-Login: isiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I somehow still get build failures, am I doing something wrong? (I'm on unstable)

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
