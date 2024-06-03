From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `pnpm.configHook` / `npmHooks.npm{Install,Build}Hook`: Support `pnpm-workspace.yaml` projects
Date: Mon, 03 Jun 2024 13:13:50 +0000
Message-ID: <316908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316908
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per the issue mentioned here:

https://github.com/NixOS/nixpkgs/pull/290715#issuecomment-2144543728

And [the docs](https://nixos.org/manual/nixpkgs/unstable/#javascript-pnpm-sourceRoot) (link will be correct once https://github.com/NixOS/nixpkgs/pull/290715 reaches the channels).

We need to think about a way to support projects that use `pnpm-workspace.yaml`.

cc @Scrumplex .

---
GitHub: https://github.com/NixOS/nixpkgs/issues/316908
