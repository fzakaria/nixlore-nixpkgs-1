From: "ojsef39" <ojsef39@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Discord with Vencord not working/ app is damaged
Date: Thu, 14 Nov 2024 17:52:21 +0000
Message-ID: <355950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355950
X-GitHub-Login: ojsef39
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

The Discord App is damaged when installed with Vencord.

Thanks in advance for looking into this :)

## Steps To Reproduce

Steps to reproduce the behavior:

1. Install Discord like this:
```nix
{ pkgs, lib, vars, ... }: 
{
  environment.systemPackages = with pkgs; [
    (discord.override {
      withVencord = true;
    })  # Discord with Vencord
  ];
}
```
2. Open Discord

## Expected behavior

I expected the app to open normally as described here:
https://github.com/NixOS/nixpkgs/issues/259297#issuecomment-1752114901

## Screenshots

https://github.com/user-attachments/assets/40ad822b-5c3f-441c-a925-7931c4785fe8

## Additional context

I tried different scenarios like installing both the override and discord, i removed every remains of discord and installed only discord and then afterward added the override and more, but everything i tried doesn't seem to work

## Metadata
```nix
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.2.0, macOS 15.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/Users/user/.nix-defexpr/channels/nixpkgs`
```
## Notify maintainers
@Artturin
@donatello
@Infinidoge
@jopejoe1
@Scrumplex

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/355950
