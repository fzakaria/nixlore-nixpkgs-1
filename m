From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffizer: init at 2.13.1
Date: Sat, 11 Jan 2025 22:16:13 +0000
Message-ID: <370378.c2585462807@nixpkgs.nixlore.dev>
In-Reply-To: <370378@nixpkgs.nixlore.dev>
References: <370378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370378#issuecomment-2585462807
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One test is failing. https://paste.fliegendewurst.eu/dLeV3d.log
```
failures:
---- git::git2::tests::retrieve_should_update_existing_template stdout ----
thread 'git::git2::tests::retrieve_should_update_existing_template' panicked at src/git/git2.rs:102:14:
setting default subscriber failed: SetGlobalDefaultError("a global default trace dispatcher has already been set")
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
failures:
    git::git2::tests::retrieve_should_update_existing_template
```
