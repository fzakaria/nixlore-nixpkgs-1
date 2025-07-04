From: "lonerOrz" <lonerOrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bongocat: init at 0.6.2
Date: Fri, 04 Jul 2025 11:22:37 +0000
Message-ID: <422358.c3035710450@nixpkgs.nixlore.dev>
In-Reply-To: <422358@nixpkgs.nixlore.dev>
References: <422358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422358#issuecomment-3035710450
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 422358`

Logs: https://github.com/lonerOrz/nixpkgs-review-gha/actions/runs/16072254117

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- bongocat

---
### `aarch64-linux`

  :x: 1 package failed to build:

- bongocat

---

Error logs: `aarch64-linux`

bongocat
<pre>test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

   Doc-tests bongo_cat_lib

running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

/build/source
Finished cargoCheckHook
checkPhase completed in 6 minutes 43 seconds
Running phase: glibPreInstallPhase
@nix { "action": "setPhase", "phase": "glibPreInstallPhase" }
Running phase: glibPreInstallPhase
@nix { "action": "setPhase", "phase": "glibPreInstallPhase" }
Running phase: glibPreInstallPhase
@nix { "action": "setPhase", "phase": "glibPreInstallPhase" }
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
install: cannot stat 'target/x86_64-unknown-linux-gnu/release/bongo-cat': No such file or directory</pre>
