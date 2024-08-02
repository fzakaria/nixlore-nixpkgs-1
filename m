From: "qbit" <qbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veilid: 0.3.3 -> 0.3.4
Date: Fri, 02 Aug 2024 19:08:09 +0000
Message-ID: <331817.c2265981386@nixpkgs.nixlore.dev>
In-Reply-To: <331817@nixpkgs.nixlore.dev>
References: <331817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331817#issuecomment-2265981386
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One of the errors:

```
error[E0433]: failed to resolve: could not find `Builder` in `task`
   --> veilid-tools/src/spawn.rs:58:54
    |
58  |                     MustJoinHandle::new(tokio::task::Builder::new().name(name).spawn(future).unwrap())
    |                                                      ^^^^^^^ could not find `Builder` in `task`
    |
note: found an item that was configured out
   --> /build/cargo-vendor-dir/tokio-1.39.2/src/task/mod.rs:368:26
    |
368 |         pub use builder::Builder;
    |                          ^^^^^^^
help: consider importing one of these items
    |
```
