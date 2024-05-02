From: "PassiveLemon" <PassiveLemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alvr: build from source
Date: Thu, 02 May 2024 22:15:55 +0000
Message-ID: <308097.c2091834188@nixpkgs.nixlore.dev>
In-Reply-To: <308097@nixpkgs.nixlore.dev>
References: <308097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308097#issuecomment-2091834188
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Appears to build fine but upon running alvr_dashboard, it fails:
```
[18:14:41.026283555 INFO alvr_server_io] Session extrapolated successfully. Old session.json is stored as session_old.json
thread 'main' panicked at alvr/dashboard/src/main.rs:114:6:
called `Result::unwrap()` on an `Err` value: WinitEventLoop(NotSupported(NotSupportedError))
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```
