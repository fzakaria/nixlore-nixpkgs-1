From: "jackmac92" <jackmac92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: stylish: undefined symbol panic
Date: Sat, 18 Jan 2025 20:58:29 +0000
Message-ID: <374885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374885
X-GitHub-Login: jackmac92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

styli.sh stopped working a few months ago

styli.sh --gnome --nitrogen --directory $HOME/Pictures/wallpapers                                                                                                                                                                                            
/nix/store/mscd24c452nh2vbnp67ywxj638sh9dl5-dconf-0.40.0-lib/lib/gio/modules/libdconfsettings.so: undefined symbol: g_assertion_message_cmpint
Failed to load module: /nix/store/mscd24c452nh2vbnp67ywxj638sh9dl5-dconf-0.40.0-lib/lib/gio/modules/libdconfsettings.so
/nix/store/mscd24c452nh2vbnp67ywxj638sh9dl5-dconf-0.40.0-lib/lib/gio/modules/libdconfsettings.so: undefined symbol: g_assertion_message_cmpint
Failed to load module: /nix/store/mscd24c452nh2vbnp67ywxj638sh9dl5-dconf-0.40.0-lib/lib/gio/modules/libdconfsettings.so



### Steps to reproduce

Install via nixpkgs/release-24.11 and attempt to run the command with `--gnome` and `--nitrogen` flags. It does not error when these flags are skipped on my machine. But it also doesn't change the wallpaper without them.

### Expected behaviour

Updates wallpaper successfully

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

The version of stylish used seems a bit out of date `stylish-unstable-2022-12-05`

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.3-76060903-generic, Pop!_OS, 22.04 LTS, nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.8`
 - nixpkgs: `/home/jmccown/.nix-defexpr/channels/nixpkgs`



### Notify maintainers

@t-chab 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/374885
