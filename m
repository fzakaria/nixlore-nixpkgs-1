From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waybar-module-pomodoro: init at 0.2.1
Date: Mon, 06 Oct 2025 07:54:08 +0000
Message-ID: <411485.c3370358468@nixpkgs.nixlore.dev>
In-Reply-To: <411485@nixpkgs.nixlore.dev>
References: <411485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411485#issuecomment-3370358468
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One of the tests here are flaky. Fails about once every 3 or 4 runs. Probably an issue for upstream to fix, but maybe it should be disabled in the meanwhile

```
       > failures:
       >
       > ---- services::cache::tests::test_store_and_restore stdout ----
       > Error: Error("EOF while parsing a value", line: 1, column: 0)
       >
       >
       > failures:
       >     services::cache::tests::test_store_and_restore
       >
       > test result: FAILED. 45 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 3.01s
```
