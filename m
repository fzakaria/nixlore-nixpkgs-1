From: "getreu" <getreu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `gscan2pdf`: can not open Edit->Preferences
Date: Sun, 03 Mar 2024 11:17:03 +0000
Message-ID: <292991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292991
X-GitHub-Login: getreu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`gscan2pdf`: can not open Edit->Preferences

### Steps To Reproduce

`gscan2pdf`: can not open Edit->Preferences


### Expected behavior

A dialogue should happen


### Screenshots

This is the debug log:

```sh
gscan2pdf --debug info
```

```
(net.sourceforge.gscan2pdf:30623): Gtk-CRITICAL **: 13:03:30.672: gtk_spin_button_new_with_range: assertion 'step != 0.0' failed
WARN - *** unhandled exception in callback: - system: `"x86_64-linux"`

***   Can't call method "set_value" on an undefined value at /nix/store/f9va0gsg0v8xy456rs56ih4x6bkwi11r-perl5.38.2-gscan2pdf-2.13.2/bin/..gscan2pdf-wrapped-wrapped line 7338.
***  ignoring at /nix/store/467iarwraj548d030mfxx6nll0n19x2j-perl5.38.2-Glib-Object-Introspection-0.051/lib/perl5/site_perl/5.38.2/x86_64-linux-thread-multi/Glib/Object/Introspection.pm line 67.
```


### Additional context
Add any other context about the problem here.

### Notify maintainers

@pacien 


### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.79, NixOS, 23.11 (Tapir), 23.11.4976.79baff8812a0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/292991
