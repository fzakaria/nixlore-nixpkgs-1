From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stylua: 0.20.0 -> 2.0.1
Date: Tue, 19 Nov 2024 02:41:14 +0000
Message-ID: <357129.c2484588339@nixpkgs.nixlore.dev>
In-Reply-To: <357129@nixpkgs.nixlore.dev>
References: <357129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357129#issuecomment-2484588339
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 357129`

---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- sile
- sile.dev
- sile.doc
- sile.man
- stylua

---
### `x86_64-darwin`

  :x: 4 packages failed to build:

- sile
- sile.dev
- sile.doc
- sile.man

  :white_check_mark: 1 package built:

- stylua

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- sile
- sile.dev
- sile.doc
- sile.man

  :white_check_mark: 1 package built:

- stylua

---

Error log in x86_64-darwin
```
error: builder for '/nix/store/3d3a87fh7vxp9yzw61yxddjy0j6d7wv5-sile-0.15.6.drv' failed with exit code 2;
       last 25 log lines:
       >                 ...
       >             "_lua_typename", referenced from:
       >                 mlua::util::to_string::hd2ada0accf1a0f56 in libmlua-ca364491aa9b1beb.rlib(mlua-ca364491aa9b1beb.mlua.89b56ef6b6e8dc5f-cgu.15.rcgu.o)
       >                 mlua::state::raw::RawLua::get_userdata_type_id::h16202276768eed50 in libsile-1248fd9c84a44daa.rlib(sile-1248fd9c84a44daa.sile.fc8ba726b3d62b50-cgu.04.rcgu.o)
       >                 mlua_sys::lua52::compat::luaL_tolstring::h6d757582c691b372 in libmlua_sys-6d6bcabcd53faafb.rlib(mlua_sys-6d6bcabcd53faafb.mlua_sys.b647151f90a13d81-cgu.0.rcgu.o)
       >             "_lua_xmove", referenced from:
       >                 mlua::state::raw::RawLua::create_table_with_capacity::h77102513d2c9aadb in libmlua-ca364491aa9b1beb.rlib(mlua-ca364491aa9b1beb.mlua.89b56ef6b6e8dc5f-cgu.03.rcgu.o)
       >                 mlua::state::raw::RawLua::push_value::h6fd413bb9d9c29a3 in libmlua-ca364491aa9b1beb.rlib(mlua-ca364491aa9b1beb.mlua.89b56ef6b6e8dc5f-cgu.03.rcgu.o)
       >                 mlua::state::raw::RawLua::stack_value::h1b9bf19a3e7e8afe in libmlua-ca364491aa9b1beb.rlib(mlua-ca364491aa9b1beb.mlua.89b56ef6b6e8dc5f-cgu.03.rcgu.o)
       >                 mlua::state::raw::RawLua::create_callback::h232c9887c454666e in libmlua-ca364491aa9b1beb.rlib(mlua-ca364491aa9b1beb.mlua.89b56ef6b6e8dc5f-cgu.03.rcgu.o)
       >                 mlua::state::util::callback_error_ext::PreallocatedFailure::use::h8115ee39dd96558e in libmlua-ca364491aa9b1beb.rlib(mlua-ca364491aa9b1beb.mlua.89b56ef6b6e8dc5f-cgu.13.rcgu.o)
       >                 mlua::state::util::callback_error_ext::PreallocatedFailure::release::h2cc5717dd500e94e in libmlua-ca364491aa9b1beb.rlib(mlua-ca364491aa9b1beb.mlua.89b56ef6b6e8dc5f-cgu.13.rcgu.o)
       >                 mlua::state::Lua::coerce_string::h5c9a44cb6587b72e in libmlua-ca364491aa9b1beb.rlib(mlua-ca364491aa9b1beb.mlua.89b56ef6b6e8dc5f-cgu.07.rcgu.o)
       >                 ...
       >           ld: symbol(s) not found for architecture x86_64
       >           clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
       >           
       >
       > error: could not compile `rusile` (lib) due to 1 previous error
       > install: cannot stat './target/release/librusile.so': No such file or directory
       > make[2]: *** [Makefile:1946: rusile.so] Error 1
       > make[2]: Leaving directory '/private/tmp/nix-build-sile-0.15.6.drv-0/sile-0.15.6'
       > make[1]: *** [Makefile:1152: all-recursive] Error 1
       > make[1]: Leaving directory '/private/tmp/nix-build-sile-0.15.6.drv-0/sile-0.15.6'
       > make: *** [Makefile:738: all] Error 2
       For full logs, run 'nix log /nix/store/3d3a87fh7vxp9yzw61yxddjy0j6d7wv5-sile-0.15.6.drv'.
error: 1 dependencies of derivation '/nix/store/nsq834lyv8bg0bxkc87ldrgqrnxngq91-review-shell.drv' failed to build
```
