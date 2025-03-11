From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] versatiles: 0.14.5 -> 0.15.2
Date: Tue, 11 Mar 2025 17:35:09 +0000
Message-ID: <388512.c2715175853@nixpkgs.nixlore.dev>
In-Reply-To: <388512@nixpkgs.nixlore.dev>
References: <388512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388512#issuecomment-2715175853
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
 last 25 log lines:
 > ---- tools::server::tile_server::tests::server stdout ----
 > server starts listening on 127.0.0.1:50001
 > thread 'tools::server::tile_server::tests::server' panicked at versatiles/src/tools/server/tile_server.rs:377:30:
 > called `Result::unwrap()` on an `Err` value: Operation not permitted (os error 1)
 >
 > ---- tools::server::tile_server::tests::tile_server_new stdout ----
 > server starts listening on 127.0.0.1:50003
 > thread 'tools::server::tile_server::tests::tile_server_new' panicked at versatiles/src/tools/server/tile_server.rs:416:9:
 > assertion failed: server.start().await.is_ok()
 >
 > ---- tools::serve::tests::test_local stdout ----
 >    /tiles/test/*                   <-  /private/tmp/nix-build-versatiles-0.15.2.drv-1/source/versatiles/../testdata/berlin.mbtiles
 > server starts listening on 127.0.0.1:65001
 > thread 'tools::serve::tests::test_local' panicked at versatiles/src/tools/serve.rs:171:10:
 > called `Result::unwrap()` on an `Err` value: Operation not permitted (os error 1)
 >
 >
 > failures:
 >     tools::serve::tests::test_local
 >     tools::server::tile_server::tests::server
 >     tools::server::tile_server::tests::tile_server_new
 >
 > test result: FAILED. 38 passed; 3 failed; 0 ignored; 0 measured; 4 filtered out; finished in 0.06s
 >
 > error: test failed, to rerun pass `-p versatiles --bin versatiles`
 For full logs, run 'nix log /nix/store/bvkbi8sqpwsa4qcdkdd6c8wgdybib18v-versatiles-0.15.2.drv'.
```
