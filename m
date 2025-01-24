From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limo: 1.0.11 > 1.1
Date: Fri, 24 Jan 2025 13:34:15 +0000
Message-ID: <376325.rc1928686158@nixpkgs.nixlore.dev>
In-Reply-To: <376325.patch.d2bf369b06a3@nixpkgs.nixlore.dev>
References: <376325@nixpkgs.nixlore.dev> <376325.patch.d2bf369b06a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376325#discussion_r1928686158
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/limo/package.nix b/pkgs/by-name/li/limo/package.nix

IDK if it's related to this bump, or a prior issue...

Line 66:

```nix
(lib.cmakeBool "USE_SYSTEM_LIBUNRAR" true)
```

Seems to be redundant; that variable shows up in the CMAKE unused variables warning:

```
Manually-specified variables were not used by the project:
  ...
  USE_SYSTEM_LIBUNRAR
```
