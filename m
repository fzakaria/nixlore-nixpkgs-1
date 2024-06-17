From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KMail on Plasma6 on wayland: "Plugin library 'ktexttemplate_defaulttags' not found."
Date: Mon, 17 Jun 2024 09:38:47 +0000
Message-ID: <320498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320498
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

In kmail on plasma6 on wayland on nixos-stable, opening an email opens a window that says:

```
Plugin library 'ktexttemplate_defaulttags' not found.
```

### Steps To Reproduce

Steps to reproduce the behavior:
1. Open a mail from `kmail` from `kdePackages` in a wayland session


### Expected behavior

Email is shown

### Screenshots

![image](https://github.com/NixOS/nixpkgs/assets/427866/d6ea1ae6-ae96-49b3-84a9-15f5a0c9a18f)

### Notify maintainers

@NixOS/qt-kde 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`                                                                                                                                                                                                                                                                                
 - host os: `Linux 6.6.33, NixOS, 24.05 (Uakari), 24.05.git.cc54fb41d137`                                                                                                                                                                                                                                  
 - multi-user?: `yes`                                                                                                                                                                                                                                                                                      
 - sandbox: `yes`                                                                                                                                                                                                                                                                                          
 - version: `nix-env (Nix) 2.18.2`                                                                                                                                                                                                                                                                         
 - nixpkgs: `/var/src/nixpkgs`                                                                                                                                                                                                                                                                             
 
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/320498
