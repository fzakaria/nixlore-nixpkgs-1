From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 0.135.2 -> 0.136.2
Date: Thu, 23 May 2024 10:11:42 +0000
Message-ID: <313886.c2126732521@nixpkgs.nixlore.dev>
In-Reply-To: <313886@nixpkgs.nixlore.dev>
References: <313886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313886#issuecomment-2126732521
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
error: builder for '/nix/store/gf5hnwkm36d8r4l77nz3i8bz2v1fy6fj-zed-0.136.2.drv' failed with exit code 101;
       last 10 log lines:
       > assertion failed: workspace.left_dock().read(cx).is_open()
       > note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       >
       >
       > failures:
       >     zed::tests::test_open_paths_action
       >
       > test result: FAILED. 16 passed; 1 failed; 0 ignored; 0 measured; 2 filtered out; finished in 1.04s
       >
       > error: test failed, to rerun pass `--bin Zed`
       For full logs, run 'nix-store -l /nix/store/gf5hnwkm36d8r4l77nz3i8bz2v1fy6fj-zed-0.136.2.drv'.
```

There's also *a lot* of error messages from passing tests (mainly about not finding svg files for icons and sqlite data insertions?)
