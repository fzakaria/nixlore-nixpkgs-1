From: "jordan-bravo" <jordan-bravo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: element-desktop: Can't log in
Date: Mon, 19 May 2025 17:09:57 +0000
Message-ID: <408795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408795
X-GitHub-Login: jordan-bravo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

### Steps to reproduce

I'm experiencing the following bug on both the flatpak installation (`im.riot.Riot`) as well as the installation from `nixpkgs` on NixOS.


After entering in my login credentials and clicking `Continue`, nothing happens.

### Steps to reproduce

1. Do a fresh install.
2. Open the app. Click `Continue` on the sign in screen.
3. A tab is opened up in my default browser. I have tested this with both Firefox and Gnome Web (aka Epiphany) browsers.
4. When I try to sign in with my username and password, I'm taking to the following screen in the browser (see screenshot)
5. I click `Continue`.

### Expected behaviour

It should log me into my account.

### Screenshots

![Image](https://github.com/user-attachments/assets/9f7c2f8f-2ab2-401b-a446-bad3d6d660f5)


### Relevant log output

```console

```

### Additional context

I filed a [bug report on the upstream element-desktop repo](https://github.com/element-hq/element-desktop/issues/2328) and they said they won't investigate because they don't support the nixpkgs version or the flatpak.

I have also filed a [bug report on the flathub repo for im.riot.Riot](https://github.com/flathub/im.riot.Riot/issues/523).

### System metadata

```
❯ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.02 MiB download, 0.06 MiB unpacked):
  /nix/store/nivcx63drxqzm6pic6vm2wbkxl368w83-stdenv-linux
copying path '/nix/store/nivcx63drxqzm6pic6vm2wbkxl368w83-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.28, NixOS, 25.05 (Warbler), 25.05.20250515.e06158e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/126fp22lvqmnfv1p290vcpmbf8yab4a5-source`
```

### Notify maintainers

@Ma27 @fadenb @mguentner @dali99 @NickCao @teutat3s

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
GitHub: https://github.com/NixOS/nixpkgs/issues/408795
