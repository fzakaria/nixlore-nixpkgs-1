From: "sylvi-3" <sylvi-3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vesktop settings missing in vesktop menu
Date: Wed, 08 May 2024 23:28:45 +0000
Message-ID: <310227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310227
X-GitHub-Login: sylvi-3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When using Vesktop, installed as a nix package, (`pkgs.vesktop`) there seems to be no evidence of vencord being installed at all. Running the `vesktop` command will, indeed, start up the app, including the custom vencord startup animation, but there are no settings for custom CSS, plugins, or vencord-specific options.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Use the unstable branch of nixpkgs to install `pkgs.vesktop`
2. Run the `vesktop` command to start up the application
3. Attempt to edit the vencord settings in-app

### Expected behavior
There is supposed to be a section in the discord settings menu with the title "Vencord", where plugin settings, custom CSS, and other new options are available.

### Screenshots
As you can see, the Vencord settings in the nixpkgs version of Vesktop are missing:
![20240508-1921-screenie](https://github.com/NixOS/nixpkgs/assets/167730518/8380c1b5-3d92-4263-8131-faedd7db8246)

However, the Flatpak of Vesktop works properly, which I think is evidence that this is a nixpkgs issue.
![20240508-1922-screenie](https://github.com/NixOS/nixpkgs/assets/167730518/251a8e7c-a31a-4517-976b-119adef9308a)


### Additional context
I am installing `pkgs.vesktop` using `home.packages`, although I don't think this makes any significant difference.

### Notify maintainers
@getchoo 
@Scrumplex 
@vgskye 
@pluiedev 

### Metadata
The results of `nix-shell -p nix-info --run "nix-info -m"`:
```
- system: `"x86_64-linux"`
 - host os: `Linux 6.6.27, NixOS, 24.05 (Uakari), 24.05.20240416.5672bc9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/3kwj19dbdfxnjbcns4hw307ylhz3wgrm-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/310227
