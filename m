From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ntpd-rs: migrate to by-name & add updateScript, 1.2.0 -> 1.2.2
Date: Mon, 15 Jul 2024 20:31:55 +0000
Message-ID: <327441.c2229348528@nixpkgs.nixlore.dev>
In-Reply-To: <327441@nixpkgs.nixlore.dev>
References: <327441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327441#issuecomment-2229348528
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems like a build-failure?

```
failures:
---- daemon::ntp_source::tests::test_deny_stops_poll stdout ----
thread 'daemon::ntp_source::tests::test_deny_stops_poll' panicked at ntpd/src/daemon/ntp_source.rs:739:9:
assertion failed: timestamp.is_some()
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
---- daemon::ntp_source::tests::test_timeroundtrip stdout ----
thread 'daemon::ntp_source::tests::test_timeroundtrip' panicked at ntpd/src/daemon/ntp_source.rs:698:35:
called `Option::unwrap()` on a `None` value
failures:
    daemon::ntp_source::tests::test_deny_stops_poll
    daemon::ntp_source::tests::test_timeroundtrip
```
