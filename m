From: "leon-erd" <leon-erd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: BUG: universal-android-debloater gui does not display any font
Date: Mon, 08 Apr 2024 11:05:55 +0000
Message-ID: <297161.c2042464409@nixpkgs.nixlore.dev>
In-Reply-To: <297161@nixpkgs.nixlore.dev>
References: <297161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297161#issuecomment-2042464409
X-GitHub-Login: leon-erd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After update to `1.0.3` the program does not launch anymore for me.
```bash
➜  ~ RUST_BACKTRACE=full uad-ng
thread 'main' panicked at /build/universal-android-debloater-1.0.3-vendor.tar.gz/iced_winit/src/application.rs:119:10:
Create event loop: Os(OsError { line: 80, file: "/build/universal-android-debloater-1.0.3-vendor.tar.gz/winit/src/platform_impl/linux/wayland/event_loop/mod.rs", error: WaylandError(Connection(NoWaylandLib)) })
stack backtrace:
   0:     0x56091f2f9df5 - <std::sys_common::backtrace::_print::DisplayBacktrace as core::fmt::Display>::fmt::hc7227e0e319a0b38
   1:     0x56091ef8a8f0 - core::fmt::write::hab7a2cb9fb1eea10
   2:     0x56091f2d814e - std::io::Write::write_fmt::h5d9ea37d99fc8ea3
   3:     0x56091f2fa73e - std::sys_common::backtrace::print::h7ef6b9088506adf3
   4:     0x56091f2fa43a - std::panicking::default_hook::{{closure}}::h2be91e085f955e55
   5:     0x56091f2fb2d1 - std::panicking::rust_panic_with_hook::hcb0f9a863644f6c2
   6:     0x56091f2fad60 - std::panicking::begin_panic_handler::{{closure}}::hb3736c891f535df7
   7:     0x56091f2facb6 - std::sys_common::backtrace::__rust_end_short_backtrace::h5c867a2182e2e40a
   8:     0x56091f2facaf - rust_begin_unwind
   9:     0x56091ef87394 - core::panicking::panic_fmt::h71234a7826c31033
  10:     0x56091ef91ad2 - core::result::unwrap_failed::h2624e52cdacd8e70
  11:     0x56091f3eed00 - iced_winit::application::run::h78660dfdb78f66fc
  12:     0x56091f48fe6a - uad_ng::main::h6810afafe01741b9
  13:     0x56091ef2e4ad - std::sys_common::backtrace::__rust_begin_short_backtrace::hae8a726e089e2839
  14:     0x56091f48f0c3 - main
  15:     0x7f946da6910e - __libc_start_call_main
  16:     0x7f946da691c9 - __libc_start_main@@GLIBC_2.34
  17:     0x56091ef26ca5 - _start
  18:                0x0 - <unknown>
```
@KamilaBorowska
