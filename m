From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: git-branchless
Date: Mon, 09 Sep 2024 20:30:48 +0000
Message-ID: <338971.c2339030542@nixpkgs.nixlore.dev>
In-Reply-To: <338971@nixpkgs.nixlore.dev>
References: <338971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338971#issuecomment-2339030542
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well for me on linux in english locale, there's only one test failing, but nevertheless...
> 
> ```
> 
> failures:
>     test_amend_undo
> 
> test result: FAILED. 16 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.75s
> ```

In [this issue](https://github.com/arxanas/git-branchless/issues/1345), @arxanas states a failing `test_amend_undo` is safe to ignore.
