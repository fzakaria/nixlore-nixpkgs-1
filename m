From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picture-of-the-day: init at 1.4.3
Date: Sun, 18 May 2025 08:16:29 +0000
Message-ID: <405768.c2888849158@nixpkgs.nixlore.dev>
In-Reply-To: <405768@nixpkgs.nixlore.dev>
References: <405768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405768#issuecomment-2888849158
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
thread 'main' panicked at src/config.rs:97:14:
called `Option::unwrap()` on a `None` value
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

thread 'main' panicked at library/core/src/panicking.rs:218:5:
panic in a function that cannot unwind
stack backtrace:
   0:     0x64dc83239d80 - <std::sys::backtrace::BacktraceLock::print::DisplayBacktrace as core::fmt::Display>::fmt::h9edbd6e38a8b0805
   1:     0x64dc83253483 - core::fmt::write::h7b1248e5e0c79c78
   2:     0x64dc83210ec3 - std::io::Write::write_fmt::h5e301665499081bf
   3:     0x64dc83239c23 - std::sys::backtrace::BacktraceLock::print::h4a386d2ef944f43e
   4:     0x64dc832360dc - std::panicking::default_hook::{{closure}}::h61b7aa0fc15f236b
   5:     0x64dc83235fe9 - std::panicking::default_hook::h2d21379b0b23a14f
   6:     0x64dc8323660f - std::panicking::rust_panic_with_hook::h100726ba9570b85a
   7:     0x64dc8323a266 - std::panicking::begin_panic_handler::{{closure}}::h141712493bfacf0c
   8:     0x64dc83239f99 - std::sys::backtrace::__rust_end_short_backtrace::h891003731531c924
   9:     0x64dc8323617d - rust_begin_unwind
  10:     0x64dc8309720d - core::panicking::panic_nounwind_fmt::ha2f9a57c040716ff
  11:     0x64dc830972a2 - core::panicking::panic_nounwind::h9817f69376d9bbc4
  12:     0x64dc83097365 - core::panicking::panic_cannot_unwind::h0197944997fd9fc5
  13:     0x64dc830d7f9c - gio::subclass::application::application_startup::h5629cdbbf6590504
  14:     0x7dc3573481f1 - _g_closure_invoke_va
  15:     0x7dc35735e5a1 - signal_emit_valist_unlocked
  16:     0x7dc357364122 - g_signal_emit_valist
  17:     0x7dc3573641df - g_signal_emit
  18:     0x7dc3564f5a46 - g_application_register
  19:     0x7dc3564f5ed8 - g_application_real_local_command_line
  20:     0x64dc830d8320 - gio::subclass::application::application_local_command_line::hb50b6772fa5b3516
  21:     0x7dc3564f6248 - g_application_run
  22:     0x64dc830f2e80 - gio::application::ApplicationExtManual::run::h91298fe1c3f820f8
  23:     0x64dc83111563 - pictureoftheday::main::hc4b4fe898795c3e5
  24:     0x64dc830fec43 - std::sys::backtrace::__rust_begin_short_backtrace::hc18141c3cb8bbdda
  25:     0x64dc831393f9 - std::rt::lang_start::{{closure}}::he3bc453dd4032e78
  26:     0x64dc83218975 - std::rt::lang_start_internal::he3cad277a2bdfe30
  27:     0x64dc83111a15 - main
  28:     0x7dc355c2a47e - __libc_start_call_main
  29:     0x7dc355c2a539 - __libc_start_main_impl
  30:     0x64dc83097815 - _start
  31:                0x0 - <unknown>
thread caused non-unwinding panic. aborting.
Aborted (core dumped)

```
