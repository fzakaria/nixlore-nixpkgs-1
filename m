From: "MaxSilvesterQWE" <MaxSilvesterQWE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: metasploit: msfelfscan is missing
Date: Sat, 18 Nov 2023 17:49:29 +0000
Message-ID: <268338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268338
X-GitHub-Login: MaxSilvesterQWE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`msfelfscan` is not included in the `metasploit` package.

### Steps To Reproduce
1. install `metasploit`
2. try to execute `msfelfscan`

```console
$ nix-shell -p 'metasploit' --run msfelfscan
/tmp/nix-shell-830356-0/rc: line 3: msfelfscan: command not found
```

### Expected behavior
`msfelfscan` should be included.

### Additional context
The [archlinux package](https://archlinux.org/packages/extra/x86_64/metasploit/) of `metasploit` includes `msfelfscan`. ([file list](https://archlinux.org/packages/extra/x86_64/metasploit/files/))

### Notify maintainers

@makefu @fabaff

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.61, NixOS, 23.11 (Tapir), 23.11pre544052.85f1ba3e5167`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.1`
 - channels(root): `"nixos"`
 - channels(maxsilvester): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/268338
