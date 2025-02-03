From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goose-cli: init at 1.0.4
Date: Mon, 03 Feb 2025 02:38:08 +0000
Message-ID: <378111.c2629767756@nixpkgs.nixlore.dev>
In-Reply-To: <378111@nixpkgs.nixlore.dev>
References: <378111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378111#issuecomment-2629767756
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

       > failures:
       >
       > ---- developer::tests::test_text_editor_undo_edit stdout ----
       > thread 'developer::tests::test_text_editor_undo_edit' panicked at crates/goose-mcp/src/developer/mod.rs:159:43:
       > should have a current working dir: Os { code: 2, kind: NotFound, message: "No such file or directory" }
       > note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       >
       > ---- developer::tests::test_text_editor_write_and_view_file stdout ----
       > thread 'developer::tests::test_text_editor_write_and_view_file' panicked at crates/goose-mcp/src/developer/mod.rs:159:43:
       > should have a current working dir: Os { code: 2, kind: NotFound, message: "No such file or directory" }
       >
       >
       > failures:
       >     developer::tests::test_text_editor_undo_edit
       >     developer::tests::test_text_editor_write_and_view_file
       >
       > test result: FAILED. 5 passed; 2 failed; 0 ignored; 0 measured; 2 filtered out; finished in 0.01s
