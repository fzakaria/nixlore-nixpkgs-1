From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cargo-tauri: 1.7.1-unstable-2024-08-16 -> 2.1.0
Date: Mon, 11 Nov 2024 00:57:52 +0000
Message-ID: <346277.c2467036393@nixpkgs.nixlore.dev>
In-Reply-To: <346277@nixpkgs.nixlore.dev>
References: <346277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346277#issuecomment-2467036393
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cargo.lock is vendored, because as [mentioned previously](https://github.com/NixOS/nixpkgs/pull/346277#discussion_r1788461518), doing `"${src}/Cargo.lock"` is a usage of import-from-derivation(IFD) and isn't allowed in nixpkgs. It's reasonable, in this case, to vendor Cargo.lock.
