From: "Rishik-Y" <Rishik-Y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lunarvim:vim-illuminate internal error
Date: Sat, 29 Mar 2025 12:07:46 +0000
Message-ID: <394302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394302
X-GitHub-Login: Rishik-Y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

`vim.tbl_add_reverse_lookup is deprecated. Run ":checkhealth vim.deprecated" for more informat`

```
vim-illuminate: An internal error has occured: false".../lazy/opt/nvim-treesitter/lua/nvim-treesitter/loc
als.lua:286: attempt to call method 'parent' (a nil value)"  
```

### Steps to reproduce

Run; `lvim "File"`

### Expected behaviour

Normal Lunarvim opening file.

### Screenshots

![Image](https://github.com/user-attachments/assets/32d348b4-fdfa-41b8-be70-62924b6e6f36)
![Image](https://github.com/user-attachments/assets/db8910c2-e8e6-48a1-81ee-30489f264b86)
![Image](https://github.com/user-attachments/assets/f8c838f0-412e-4109-a26b-e80c3faa3fb7)

### Relevant log output

```console

```

### Additional context

Apologies if the errors are simply produced from my side
I just re-installed nixos for casual cleanup and since then lunarvim didnt seem to work.
I deleted .config/ and .local of lvim in both root and user directory
but the error seems to persist,
This is just my guess but maybe the updates from neovim and others might have broken it
https://github.com/NixOS/nixpkgs/pull/393390

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.20, NixOS, 25.05 (Warbler), 25.05pre775060.5e5402ecbcb2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos, nixpkgs"`
 - nixpkgs: `/home/Kihsir/.nix-defexpr/channels/nixpkgs`

### Notify maintainers

@prominentretail @lebensterben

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
GitHub: https://github.com/NixOS/nixpkgs/issues/394302
