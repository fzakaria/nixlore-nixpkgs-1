From: "alapshin" <alapshin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/linkwarden: init module, linkwarden: init at 2.13.0
Date: Mon, 17 Mar 2025 14:55:50 +0000
Message-ID: <347353.c2729829042@nixpkgs.nixlore.dev>
In-Reply-To: <347353@nixpkgs.nixlore.dev>
References: <347353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347353#issuecomment-2729829042
X-GitHub-Login: alapshin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if it is related but PR fails to build with `master` for me.
```
thread '<unnamed>' panicked at query-engine/query-engine-node-api/src/engine.rs:76:45:

            Failed to deserialize constructor options.

            This usually happens when the javascript object passed to the constructor is missing
            properties for the ConstructorOptions fields that must have some value.

            If you set some of these in javascript through environment variables, make sure there are
            values for data_model, log_level, and any field that is not Option<T>
            : Error { status: InvalidArg, reason: "missing field `enableTracing`", maybe_raw: 0x0 }
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
fatal runtime error: failed to initiate panic, error 5
```
