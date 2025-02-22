From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cross-seed: 6.9.1 -> 6.11.0
Date: Sat, 22 Feb 2025 12:53:58 +0000
Message-ID: <380160.rc1966510901@nixpkgs.nixlore.dev>
In-Reply-To: <380160.patch.0f52c4fc56d5@nixpkgs.nixlore.dev>
References: <380160@nixpkgs.nixlore.dev> <380160.patch.0f52c4fc56d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380160#discussion_r1966510901
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cross-seed/package.nix b/pkgs/by-name/cr/cross-seed/package.nix

The test error is:

```
machine # [    8.673315] systemd[1]: Starting cross-seed...
machine # [    8.688462] (re-start)[957]: cross-seed.service: Failed to set up mount namespacing: /var/lib/cross-seed/output: No such file or directory
machine # [    8.689366] (re-start)[957]: cross-seed.service: Failed at step NAMESPACE spawning /nix/store/ng8ck40q8cl53wza7frkg9s9izv9s340-unit-script-cross-seed-pre-start/bin/cross-seed-pre-start: No such file or directory
machine # [    8.693231] systemd[1]: cross-seed.service: Control process exited, code=exited, status=226/NAMESPACE
machine # [    8.693956] systemd[1]: cross-seed.service: Failed with result 'exit-code'.
machine # [    8.696351] systemd[1]: Failed to start cross-seed.
```
