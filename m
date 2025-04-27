From: "hackrdotsh" <hackrdotsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: code-cursor: missing entries to install `cursor` and `code` commands on NixOS
Date: Sun, 27 Apr 2025 19:01:06 +0000
Message-ID: <402342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402342
X-GitHub-Login: hackrdotsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

When launching a fresh install of cursor, it gives you the ability to optionally add commands `cursor` and `code` to the `PATH` such that you can access it via the terminal by doing
```bash
cursor ../path/to/some/folder/or/file
# or
code ../path/to/some/folder/or/file
```

The option is normally supposed to be available via the command palette (CTRL + SHIFT + P is the default keybinding to access it) however it does not show up.

### Steps to reproduce

I'm not 100% clear on the steps necessarily but this seems to be an issue depending on your environment.

Some details about mine are as follows:
- running on niri (wayland)
- using xwayland-satellite
- environment variable `DISPLAY` is set to `":0"`

To test this out locally, you can follow the following steps:

1. Launch cursor
2. Setup cursor if you haven't already making sure to forego running either one of the install code or cursor to PATH commands
3. Use the shortcut to open up the command palette and type "Shell Command:"
4. It *should* now show you the option for installing the commands to `PATH` but it doesn't for me.

### Expected behaviour

I should be able to see the command

### Screenshots

![Image](https://github.com/user-attachments/assets/ad88cedb-49d4-4ae9-b3f7-eab6aa159b2d)

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.17, NixOS, 25.05 (Warbler), 25.05.20250307.36fd87b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/pqgpwakx0m4r75zg34954w5mwi5shg89-source`
```

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/402342
