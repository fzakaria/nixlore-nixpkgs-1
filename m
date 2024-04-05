From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_lightningcss_1.24.0_=E2=86=92_1.24.1?=
Date: Fri, 05 Apr 2024 09:57:24 +0000
Message-ID: <296639.c2039380679@nixpkgs.nixlore.dev>
In-Reply-To: <296639@nixpkgs.nixlore.dev>
References: <296639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296639#issuecomment-2039380679
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build error when updating:
```
thread 'main' panicked at cargo-auditable/src/collect_audit_data.rs:77:9:
cargo metadata failure: error: Package `lightningcss-napi v0.1.0 (/build/source/napi)` does not have feature `rayon`. It has an optional dependency with that name, but that dependency uses the "dep:" syntax in the features table, so it does not have an implicit feature with that name.

note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
error: could not compile `lightningcss` (bin "lightningcss")
```
