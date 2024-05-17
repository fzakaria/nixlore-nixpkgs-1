From: "Alyuu" <Alyuu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bug on floorp browser (workspaces and keyboard shortcuts)
Date: Fri, 17 May 2024 07:37:10 +0000
Message-ID: <312383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312383
X-GitHub-Login: Alyuu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I'm trying to set up workspaces and keyboard shortcuts in the floorp browser but the options don't appear in the settings menu, I opened an [issue](https://github.com/Floorp-Projects/Floorp/issues/1153) in the floorp repo but they told me it's because there's a "private component" that it's not activated.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install Floorp via home manager
2. Open floorp
3. Go to the settings
4. There's no workspaces nor keyboard shortcuts tabs

### Expected behavior
I should be able to enable and use workspaces and also configure custom keyboard shortcuts

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/100941712/b32614c8-084d-4507-b962-ee3e7b6aa7a3)
![image](https://github.com/NixOS/nixpkgs/assets/100941712/bfb4b1d1-fb10-4cf2-8008-d7b4b672632b)
![image](https://github.com/NixOS/nixpkgs/assets/100941712/57c6d395-9be4-4351-8b33-cb2194c0e650)

### Additional context
I'm using NixOS with a flake referencing the unstable branch of nixpkgs and installing floorp via home manager in "home.packages"

### Notify maintainers
@christoph-heiss

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.30, NixOS, 24.05 (Uakari), 24.05.20240515.33d1e75`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/0qd773b63yg8435w8hpm13zqz7iipcbs-source`
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/312383
