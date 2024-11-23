From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rustdesk-flutter 1.3.2
Date: Sat, 23 Nov 2024 06:26:57 +0000
Message-ID: <356734.c2495365027@nixpkgs.nixlore.dev>
In-Reply-To: <356734@nixpkgs.nixlore.dev>
References: <356734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356734#issuecomment-2495365027
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my side is not fixed : @gepbird 

```
substituteInPlace called without any files to operate on (files must come before options!)
error: builder for '/nix/store/srn6vsc77gqg5spnz0zwy9gzg3w660pc-rustdesk-1.3.2-package-config-with-root.json.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/z585a6pjn37rqd1vmid58spbvmvb3mjs-rustdesk-1.3.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/gbkdwf5bjzwdlx9ficc6q3finyp596k4-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vnvxsz28p87hbf8w5zh5c3s156a3y702-rustdesk-1.3.2_fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/m1lry243br3wf9csv8fi85i1bksxyc0i-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/f192bvsn42disachbmgkfc4cncszaxgp-nixos-system-nixos-24.11beta708443.057f63b6dc1a.drv' failed to build
```
