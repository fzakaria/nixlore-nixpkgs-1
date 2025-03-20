From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-gamble: 2.9.0 -> 2.10.0
Date: Thu, 20 Mar 2025 23:29:58 +0000
Message-ID: <391370.c2741879707@nixpkgs.nixlore.dev>
In-Reply-To: <391370@nixpkgs.nixlore.dev>
References: <391370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391370#issuecomment-2741879707
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
> thread 'git_time_keeper::white_box::lock_file::create_as_many_as_lock_files_when_starting_several_times' panicked at tests/fixture/test_repository/test_repository_lock_file_assertions.rs:1…
┃        >
┃        > 	expected: <2>
┃        > 	but was: <1>
┃        >
┃        >
┃        >
┃        > failures:
┃        >     git_time_keeper::white_box::lock_file::create_as_many_as_lock_files_when_starting_several_times
┃        >
┃        > test result: FAILED. 143 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 2.66s
┃        >
