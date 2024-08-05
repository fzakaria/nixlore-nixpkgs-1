From: "Dodo5393" <Dodo5393@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: virt menager highlight text
Date: Mon, 05 Aug 2024 19:57:44 +0000
Message-ID: <332553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332553
X-GitHub-Login: Dodo5393
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, here's the text formatted according to the given template:
Describe the bug

I have a small issue with Virt-Manager. I have installed a ParrotOS VM. I can copy and paste between the host and the guest, but I can't highlight text in the terminal on the VM. When I try, it highlights text only while I hold the left mouse button, and I can't copy the text.
Steps To Reproduce

Steps to reproduce the behavior:

  1.  Open Virt-Manager and start the ParrotOS VM.
   2. Open a terminal within the ParrotOS VM.
   3. Attempt to highlight text in the terminal by clicking and dragging with the left mouse button.

Expected behavior

I expect to be able to highlight text in the terminal, release the left mouse button, and have the text remain highlighted so that I can copy it.


### Notify maintainers

@jtojnar 


### Metadata
 ➜ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.5, NixOS, 24.11 (Vicuna), 24.11.20240618.c00d587`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/pfqbxdicyksnqda6h5xv285sx7vamwzd-source`



Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/332553
