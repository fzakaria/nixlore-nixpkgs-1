From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustCrate: fix cross
Date: Sun, 29 Oct 2023 14:07:36 +0000
Message-ID: <264042.c1784124571@nixpkgs.nixlore.dev>
In-Reply-To: <264042@nixpkgs.nixlore.dev>
References: <264042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264042#issuecomment-1784124571
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 I know you got crate2nix working with cross-compilation in https://github.com/alamgu/alamgu — would you happen to know if our `buildRustCrate` is deficient when it comes to select the linker to link? I feel this is the case but I am clueless at how to fix it without getting into the context of debugging rustc…
