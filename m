From: "Cameo007" <Cameo007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: abcde - IO::Socket::SSL 2.009+ required for TLS support
Date: Sat, 16 Dec 2023 11:32:21 +0000
Message-ID: <274702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274702
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When I run abcde on NixOS I see the following error message
```
Grabbing entire CD - tracks:  01 02 03 04 05 06 07 08 09 10
abcde: attempting to resume from /home/pasca/Musik/Music/abcde.9b08360a..
.
IO::Socket::SSL 2.009+ required for TLS support at /nix/store/dig9fkcgnb2y167ksahri94yvfqaz0js-perl5.38.0-WebService-MusicBrainz-1.0.6/lib/perl5/site_perl/5.38.0/WebService/MusicBrainz/Request.pm line 69.
[ERROR] abcde: abcde-musicbrainz-tool failed to run; ABORT
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Get abcde via configuration or nix-shell
2. Insert a CD
3. Run `abcde`

### Expected behavior
abcde should work. (like on Ubuntu with the same config)

### Additional context
I'm using the latest version of abcde

### Notify maintainers

@gebner 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.12, NixOS, 23.11 (Tapir), 23.11.20231128.7c4c205`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(pasca): `""`
 - channels(root): `"home-manager, nixos-23.11, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/274702
