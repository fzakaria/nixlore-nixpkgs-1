From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lomiri.lomiri: 0.3.0 -> 0.4.1
Date: Mon, 28 Apr 2025 16:31:24 +0000
Message-ID: <394950.c2835828865@nixpkgs.nixlore.dev>
In-Reply-To: <394950@nixpkgs.nixlore.dev>
References: <394950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394950#issuecomment-2835828865
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like OfBorg linux runs don't wanna ... *run* ... right now. Sigh.

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 394950`

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- lomiri.lomiri
- lomiri.lomiri-session

---
```
puna@Zuki:~/.cache/nixpkgs-review/pr-394950-1
↪ nix-build --no-out-link ./nixpkgs --max-jobs 1 --cores 3 -A lomiri.lomiri.passthru.tests
/nix/store/v93z8ps2i176sgbq5zh0hd0b09vmx328-vm-test-run-lomiri-desktop-appinteractions
/nix/store/z456cs5gzg3j5fas0mmhh7wbw0y9jl2a-vm-test-run-lomiri-desktop-ayatana-indicator-bluetooth
/nix/store/5wnxgcid95i8rpyqm2svv2jq053g926i-vm-test-run-lomiri-desktop-ayatana-indicator-datetime
/nix/store/2z5a5hpmdwk57v1aiqdr21fipb0hmggn-vm-test-run-lomiri-desktop-ayatana-indicator-display
/nix/store/akc7cmgzl7ngb5kz18rqnrmfzcal1gqx-vm-test-run-lomiri-desktop-ayatana-indicator-network
/nix/store/6hag6dl1i5m3644fw72y1dhndbjg99sy-vm-test-run-lomiri-desktop-ayatana-indicator-power
/nix/store/b795h2px9n41a0m9p2zjvxcjcbkmsmmn-vm-test-run-lomiri-desktop-ayatana-indicator-session
/nix/store/wn3fzx0ywz589kb9x46skpq9c0qvl32l-vm-test-run-lomiri-desktop-ayatana-indicator-sound
/nix/store/6a4jsf4l516imgzklmsi2rwmj8bgqgd6-vm-test-run-lomiri-desktop-basics
/nix/store/p5ywi9q4bs8kji69m3d4acqqq3g81s5b-vm-test-run-lomiri-greeter
/nix/store/3hfri0v3fynga0acn1b9ppv2ihf6bdk5-vm-test-run-lomiri-keymap
```
