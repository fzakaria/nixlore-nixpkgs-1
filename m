From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ezstream: fix on darwin + clean
Date: Wed, 28 May 2025 01:53:01 +0000
Message-ID: <406610.c2914643563@nixpkgs.nixlore.dev>
In-Reply-To: <406610@nixpkgs.nixlore.dev>
References: <406610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406610#issuecomment-2914643563
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
ezstream-x86_64-darwin> FAIL: check_mdata
ezstream-x86_64-darwin> =================
ezstream-x86_64-darwin>
ezstream-x86_64-darwin> Running suite(s): MData
ezstream-x86_64-darwin> May 28 01:50:36  check_mdata[76171] <Error>: ./nonexistent: No such file or directory
ezstream-x86_64-darwin> May 28 01:50:36  check_mdata[76172] <Error>: ./nonexistent: No such file or directory
ezstream-x86_64-darwin> May 28 01:50:36  check_mdata[76172] <Error>: ./test01-artist+album+title.ogg: not an executable program
ezstream-x86_64-darwin> May 28 01:50:36  check_mdata[76172] <Error>: ./test-meta02-error.sh: exited with error code 1
ezstream-x86_64-darwin> May 28 01:50:36  check_mdata[76172] <Error>: ./test-meta03-huge.sh: exited with signal 13
ezstream-x86_64-darwin> 75%: Checks: 4, Failures: 1, Errors: 0
ezstream-x86_64-darwin> check_mdata.c:136:F:MData:test_mdata_run_program:0: Assertion 'mdata_run_program(md, "." "/test-meta03-huge.sh") == 0' failed: mdata_run_program(md, "." "/test-meta03-huge.sh") == -1, 0 == 0
ezstream-x86_64-darwin> FAIL check_mdata (exit status: 1)
```
