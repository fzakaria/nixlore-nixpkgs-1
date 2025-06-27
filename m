From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniserve: 0.29.0 -> 0.31.0
Date: Fri, 27 Jun 2025 18:28:01 +0000
Message-ID: <420189.c3014025659@nixpkgs.nixlore.dev>
In-Reply-To: <420189@nixpkgs.nixlore.dev>
References: <420189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420189#issuecomment-3014025659
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 420189`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/15933088255

---
### `x86_64-linux` (sandbox = true)

  :x: 1 package failed to build:

- miniserve

---

Error logs: `x86_64-linux`

miniserve
<pre>    = note: see issue #53667 <https://github.com/rust-lang/rust/issues/53667> for more information

error[E0658]: `let` expressions in this position are unstable
  --> src/webdav_fs.rs:72:20
   |
72 |                 if let Ok(md) = fs::symlink_metadata(&current_path).await
   |                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
   |
   = note: see issue #53667 <https://github.com/rust-lang/rust/issues/53667> for more information

error[E0658]: `let` expressions in this position are unstable
   --> src/webdav_fs.rs:138:36
    |
138 | ...                   if let Ok(md) = fs::symlink_metadata(&entry_path).await
    |                          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |
    = note: see issue #53667 <https://github.com/rust-lang/rust/issues/53667> for more information

For more information about this error, try `rustc --explain E0658`.
error: could not compile `miniserve` (bin "miniserve") due to 11 previous errors</pre>

---
### `aarch64-linux` (sandbox = true)

  :x: 1 package failed to build:

- miniserve

---

Error logs: `aarch64-linux`

miniserve
<pre>    = note: see issue #53667 <https://github.com/rust-lang/rust/issues/53667> for more information

error[E0658]: `let` expressions in this position are unstable
  --> src/webdav_fs.rs:72:20
   |
72 |                 if let Ok(md) = fs::symlink_metadata(&current_path).await
   |                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
   |
   = note: see issue #53667 <https://github.com/rust-lang/rust/issues/53667> for more information

error[E0658]: `let` expressions in this position are unstable
   --> src/webdav_fs.rs:138:36
    |
138 | ...                   if let Ok(md) = fs::symlink_metadata(&entry_path).await
    |                          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |
    = note: see issue #53667 <https://github.com/rust-lang/rust/issues/53667> for more information

For more information about this error, try `rustc --explain E0658`.
error: could not compile `miniserve` (bin "miniserve") due to 11 previous errors</pre>

---
### `x86_64-darwin` (sandbox = false)

  :x: 1 package failed to build:

- miniserve

---

Error logs: `x86_64-darwin`

miniserve
<pre>    = note: see issue #53667 <https://github.com/rust-lang/rust/issues/53667> for more information

error[E0658]: `let` expressions in this position are unstable
  --> src/webdav_fs.rs:72:20
   |
72 |                 if let Ok(md) = fs::symlink_metadata(&current_path).await
   |                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
   |
   = note: see issue #53667 <https://github.com/rust-lang/rust/issues/53667> for more information

error[E0658]: `let` expressions in this position are unstable
   --> src/webdav_fs.rs:138:36
    |
138 | ...                   if let Ok(md) = fs::symlink_metadata(&entry_path).await
    |                          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |
    = note: see issue #53667 <https://github.com/rust-lang/rust/issues/53667> for more information

For more information about this error, try `rustc --explain E0658`.
error: could not compile `miniserve` (bin "miniserve") due to 11 previous errors</pre>

---
### `aarch64-darwin` (sandbox = false)

  :x: 1 package failed to build:

- miniserve

---

Error logs: `aarch64-darwin`

miniserve
<pre>    = note: see issue #53667 <https://github.com/rust-lang/rust/issues/53667> for more information

error[E0658]: `let` expressions in this position are unstable
  --> src/webdav_fs.rs:72:20
   |
72 |                 if let Ok(md) = fs::symlink_metadata(&current_path).await
   |                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
   |
   = note: see issue #53667 <https://github.com/rust-lang/rust/issues/53667> for more information

error[E0658]: `let` expressions in this position are unstable
   --> src/webdav_fs.rs:138:36
    |
138 | ...                   if let Ok(md) = fs::symlink_metadata(&entry_path).await
    |                          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |
    = note: see issue #53667 <https://github.com/rust-lang/rust/issues/53667> for more information

For more information about this error, try `rustc --explain E0658`.
error: could not compile `miniserve` (bin "miniserve") due to 11 previous errors</pre>
