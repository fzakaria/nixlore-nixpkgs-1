From: "jolars" <jolars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waybar-module-pomodoro: init at 0.2.1
Date: Tue, 07 Oct 2025 12:19:41 +0000
Message-ID: <411485.c3376638760@nixpkgs.nixlore.dev>
In-Reply-To: <411485@nixpkgs.nixlore.dev>
References: <411485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411485#issuecomment-3376638760
X-GitHub-Login: jolars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One of the tests here are flaky. Fails about once every 3 or 4 runs. Probably an issue for upstream to fix, but maybe it should be disabled in the meanwhile
> 
> ```
>        > failures:
>        >
>        > ---- services::cache::tests::test_store_and_restore stdout ----
>        > Error: Error("EOF while parsing a value", line: 1, column: 0)
>        >
>        >
>        > failures:
>        >     services::cache::tests::test_store_and_restore
>        >
>        > test result: FAILED. 45 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 3.01s
> ```

Yeah, I saw this locally too, but though it was just some fluke.
