From: "solna86" <solna86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mozart 2 tk integration seems broken
Date: Mon, 14 Oct 2024 22:57:14 +0000
Message-ID: <348641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348641
X-GitHub-Login: solna86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Mozart 2 tk integration seems broken. Calls to the `Browse` function fail.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create an ephemeral shell with Mozart 2: `nix-shell -p mozart2`
2. Open Emacs in Oz mode: `oz`
3. Type `{Browse 1}` in the Oz buffer and evaluate with `C-. C-l`
4. An error is shown:

```
Mozart Engine 2.0.1 (Wed, 5 Sep 2018 03:16:51 +0200) playing Oz 3


Tk Module: --- text .0.1 -bd 0 -exportselection 0 -height 1 -highlightthickness 0 -padx 0 -pady 0 -selectborderwidth 0 -spacing1 0 -spacing2 0 -spacing3 0 -width 1
---  expected integer but got "Sans"
---

Tk Module: --- label .2.3
---  expected integer but got "Sans"
---

Tk Module: --- ozr [.2.3 cget -font    ]
destroy .2
---  invalid command name ".2.3"
---
```

### Expected behavior
Should open a browser window and display the integer 1.

### Notify maintainers

@layus @h7x4

### Metadata
- system: `"x86_64-linux"`
- host os: `Linux 6.11.2, NixOS, 24.11 (Vicuna), 24.11pre690827.5633bcff0c61`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.18.8`
- channels(user): `""`
- channels(root): `"nixos"`
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/348641
