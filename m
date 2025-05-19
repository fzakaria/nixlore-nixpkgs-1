From: "zeshi09" <zeshi09@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jxscout: init at 0.8.2
Date: Mon, 19 May 2025 09:15:48 +0000
Message-ID: <403921.c2890263201@nixpkgs.nixlore.dev>
In-Reply-To: <403921@nixpkgs.nixlore.dev>
References: <403921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403921#issuecomment-2890263201
X-GitHub-Login: zeshi09
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New version of this tool is available https://github.com/francisconeves97/jxscout/releases/tag/v0.8.2
And i should to note this build doesn't work with your code
```
error: builder for '/nix/store/a5cj2f1s7gbjc1vv3vjnhinvymn5j3vr-jxscout-0.8.2.drv' failed with exit code 1;
       last 25 log lines:
       >                                    - }
       >                                     +([]astanalyzer.ASTAnalyzerTreeNode) {
       >                                   }
       >              Test:           TestFormatMatchesV1/behavior_with_misc
       > --- FAIL: TestFormatMatchesV1WithExampleData (0.00s)
       >     format_test.go:287:
       >             Error Trace:    /build/source/internal/modules/ast-analyzer/format_test.go:287
       >          Error:          Not equal:
       >                              expected: 30
       >                            actual  : 2
       >             Test:           TestFormatMatchesV1WithExampleData
       >              Messages:       Expected 30 matches in the result
       >     format_test.go:307:
       >               Error Trace:    /build/source/internal/modules/ast-analyzer/format_test.go:307
       >          Error:          Should be true
       >          Test:           TestFormatMatchesV1WithExampleData
       >              Messages:       Expected category Iframe Communication to be present
       >     format_test.go:307:
       >            Error Trace:    /build/source/internal/modules/ast-analyzer/format_test.go:307
       >          Error:          Should be true
       >          Test:           TestFormatMatchesV1WithExampleData
       >              Messages:       Expected category Behavior to be present
       > FAIL
       > FAIL      github.com/francisconeves97/jxscout/internal/modules/ast-analyzer       0.010s
       > FAIL
       For full logs, run:
         nix log /nix/store/a5cj2f1s7gbjc1vv3vjnhinvymn5j3vr-jxscout-0.8.2.drv
         ```
