From: "Noodlez1232" <Noodlez1232@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: am2rlauncher: Fails to open up any .zip file
Date: Thu, 18 Apr 2024 03:16:26 +0000
Message-ID: <304963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304963
X-GitHub-Login: Noodlez1232
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Upon running AM2R launcher for the first time, and attempting to give it the AM2R1_1.zip, the application simply crashes with a segfault.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run AM2RLauncher (I used `nix run nixpkgs#am2rlauncher`)
2. Try to supply a .zip file.

### Expected behavior
Some sort of dialog box coming up allowing you to select a file.

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/12480453/a1e56498-5b3b-4b6f-8a71-325791de8edb)
![image](https://github.com/NixOS/nixpkgs/assets/12480453/5643de77-2b39-4123-8b1d-c0bc5dbc6b54)


### Additional context
N/A

### Notify maintainers
@peeley 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.25-rt29, NixOS, 24.05 (Uakari), 24.05.20240416.5672bc9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/store/3kwj19dbdfxnjbcns4hw307ylhz3wgrm-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/304963
