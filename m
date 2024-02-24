From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't access plain text/HTML email body composers in Evolution
Date: Sat, 24 Feb 2024 09:31:59 +0000
Message-ID: <291094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291094
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Symptoms: Running GNOME Evolution 3.50.1, 3.50.2, and 3.50.4, I can no longer focus the plain text or HTML body composers for emails. That is, clicking the body editor or pressing Tab while the cursor is on the subject line does nothing - the cursor simply stays on the subject line.

Workaround: Change the composer to one of the Markdown modes to be able to click on it and edit emails.

[Upstream issue](https://gitlab.gnome.org/GNOME/evolution/-/issues/2625)

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run GNOME Evolution on nixos-unstable
2. Click to create a new email
3. In the format selector (between the subject and body fields), select _Plain Text_
4. Click the body field

### Expected behavior

The body field should be focused, and I should be able to edit its contents.

### Screenshots

![image](https://github.com/NixOS/nixpkgs/assets/168301/80585513-e2b2-46c9-a381-2fc88602492b)

### Additional context

There are no error messages in the console.

### Notify maintainers

@bobby285271 @hedning @jtojnar @dasj19 @amaxine

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.78, NixOS, 24.05 (Uakari), 24.05pre586498.0e74ca98a74b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/291094
