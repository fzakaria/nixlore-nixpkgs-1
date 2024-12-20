From: "GsakuL" <GsakuL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `citrix_workspace` "No value for (enableh264hwacceleration) satisfies all lockdown requirements"
Date: Fri, 20 Dec 2024 09:07:01 +0000
Message-ID: <366751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366751
X-GitHub-Login: GsakuL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug
after upgrading from `24.05.0` to `24.08.0`, i can no longer start anything via Citrix. Instead i get the error message "No value for (enableh265hwacceleration) satisfies all lockdown requirements"

this appears, when using Firefox and klicking an Icon/App; and appears directly when startic the citrix reciever app

## Steps To Reproduce

Steps to reproduce the behavior:
a)
1. open citrix reciever

b)
1. open Firefox
3. go to Citrix Store
4. login
5. start something

## Expected behavior
just as previous versions: just start the remote session

## Screenshots

![grafik](https://github.com/user-attachments/assets/2596ac9c-c350-4801-8160-032882ced19f)

## Additional context
reverting back to `24.05.0` works again (no other packages changed).
My helpdesk said they take a look at it, but chances are very low, as they always bounce my issues back, pretty much saying "yeah we don't do Linux".
I have a `AMD Radeon RX 6800 XT` and a `AMD Ryzen 5 5600X` if that's relevant (because of h264 in the error?)
currently running `amdgpu` (double checked with `lspci -k`)
https://github.com/GsakuL/mynix/blob/main/modules/system/hardware/seifenkiste/graphics.nix

https://github.com/GsakuL/mynix/blob/main/modules/system/hardware/seifenkiste/default.nix (`boot.kernelModules = [ "kvm-amd" ]` forgot to move)
## Metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.6.66, NixOS, 25.05 (Warbler), 25.05.20241217.d3c42f1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/6zgbbqlr7nnfxpzkyj7fsl4fpg89jbw0-source`

## Notify maintainers

@flacks
---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/366751
