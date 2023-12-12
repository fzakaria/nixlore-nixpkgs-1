From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_nixos/doc:_Add_chapter_=E2=80=9Cnecessary_syste?= =?utf-8?q?m_state=E2=80=9D?=
Date: Tue, 12 Dec 2023 21:31:23 +0000
Message-ID: <273384.rc1424595160@nixpkgs.nixlore.dev>
In-Reply-To: <273384.patch.6012fe8f2d05@nixpkgs.nixlore.dev>
References: <273384@nixpkgs.nixlore.dev> <273384.patch.6012fe8f2d05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273384#discussion_r1424595160
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/administration/nixos-state.section.md b/nixos/doc/manual/administration/nixos-state.section.md
> @@ -0,0 +1,28 @@
> [...]
> +
> +## `/nix` {#sec-state-nix}
> +
> +NixOS needs the entirety of `/nix` to be persistent, as it includes:
> +- `/nix/store`, which contains all the system's executables, libraries, and supporting data;
> +- `/nix/var/nix`, which contains:
> +  - the nix daemon's database;
> +  - roots whose transitive closure is preserved when garbage-collecting the nix store;

```suggestion
  - the Nix daemon's database;
  - roots whose transitive closure is preserved when garbage-collecting the Nix store;
```
