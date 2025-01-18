From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] forgejo: 9.0.3 -> 10.0.0
Date: Sat, 18 Jan 2025 00:26:17 +0000
Message-ID: <374668.r2560190498@nixpkgs.nixlore.dev>
In-Reply-To: <374668@nixpkgs.nixlore.dev>
References: <374668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374668#pullrequestreview-2560190498
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### `x86_64-linux`

  :white_check_mark: 2 packages built:

- forgejo
- forgejo.data

~~I'll probably do some testing tomorrow, just build-tested it for now.~~

Edit: can confirm integration tests passing as well:
```
┣━━━ Builds            │ Downloads         │ Host
┃        │ ✔ 308 │     │     │       │     │ localhost
┃        │       │     │     │ ↓ 142 │     │ https://cache.nixos.org
┗━ ∑ ⏵ 0 │ ✔ 308 │ ⏸ 1 │ ↓ 0 │ ↓ 142 │ ⏸ 0 │ Finished after 7m25s
/nix/store/vivbwc7sywhbgj5rjndwrl8hzih82mng-vm-test-run-forgejo-mysql
/nix/store/cf5xmj28jficimr652zgzfbl62i4ximy-vm-test-run-forgejo-postgres
/nix/store/h7c3qnh2g3gpyydvz774r1yljbqw30vy-vm-test-run-forgejo-sqlite3
```
