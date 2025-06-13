From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] coredns: 1.11.3 -> 1.12.2
Date: Fri, 13 Jun 2025 13:18:32 +0000
Message-ID: <416006.c2970372423@nixpkgs.nixlore.dev>
In-Reply-To: <416006@nixpkgs.nixlore.dev>
References: <416006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416006#issuecomment-2970372423
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 416006`
Commit: `04f595e2c2797d2e5620bca6162c1ae3330fa0fe`

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- coredns
- coredns.man
- kuma
- kuma-experimental

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- coredns
- coredns.man
- kuma
- kuma-experimental

---
### `x86_64-darwin`

  :x: 4 packages failed to build:

- coredns
- coredns.man
- kuma
- kuma-experimental

---
### `aarch64-darwin`

  :white_check_mark: 4 packages built:

- coredns
- coredns.man
- kuma
- kuma-experimental

---

Error logs: `x86_64-darwin`

coredns
<pre>Running phase: unpackPhase
unpacking source archive /nix/store/0rw6ba1fc4q88h5v9f97918yyi8an4zn-source
source root is source
Running phase: patchPhase
Running phase: configurePhase
Running phase: buildPhase
Building subPackage .
# github.com/coredns/coredns
link: duplicated definition of symbol dlopen, from github.com/ebitengine/purego and github.com/ebitengine/purego</pre>
