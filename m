From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Apostrophe: fails to launch
Date: Fri, 27 Jun 2025 07:49:11 +0000
Message-ID: <420462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420462
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Apostrophe fails to launch because of lacking of 'telnetlib' module.

### Steps to reproduce

launch

### Expected behaviour

launch normally

### Screenshots

_No response_

### Relevant log output
```console
Traceback (most recent call last):
  File "/nix/store/jsic20yqdxdr4rx5jpncnd87kgqfc5i9-apostrophe-3.2/bin/.apostrophe-wrapped", line 68, in <module>
    sys.exit(main())
             ~~~~^^
  File "/nix/store/jsic20yqdxdr4rx5jpncnd87kgqfc5i9-apostrophe-3.2/bin/.apostrophe-wrapped", line 62, in main
    return run_application()
  File "/nix/store/jsic20yqdxdr4rx5jpncnd87kgqfc5i9-apostrophe-3.2/bin/.apostrophe-wrapped", line 51, in run_application
    from apostrophe.application import Application
  File "/nix/store/jsic20yqdxdr4rx5jpncnd87kgqfc5i9-apostrophe-3.2/lib/python3.13/site-packages/apostrophe/application.py", line 27, in <module>
    from apostrophe.main_window import MainWindow
  File "/nix/store/jsic20yqdxdr4rx5jpncnd87kgqfc5i9-apostrophe-3.2/lib/python3.13/site-packages/apostrophe/main_window.py", line 39, in <module>
    from apostrophe.text_view import ApostropheTextView
  File "/nix/store/jsic20yqdxdr4rx5jpncnd87kgqfc5i9-apostrophe-3.2/lib/python3.13/site-packages/apostrophe/text_view.py", line 24, in <module>
    from apostrophe.inline_preview import InlinePreview
  File "/nix/store/jsic20yqdxdr4rx5jpncnd87kgqfc5i9-apostrophe-3.2/lib/python3.13/site-packages/apostrophe/inline_preview.py", line 18, in <module>
    import telnetlib
ModuleNotFoundError: No module named 'telnetlib'
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.3, NixOS, 25.11 (Xantusia), 25.11.20250624.30a61f0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/1l4nm55xcq55cdp1xz3x5mfgr4c24058-source`

### Notify maintainers

@sternenseemann @Aleksanaa @getchoo @michaelgrahamevans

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
GitHub: https://github.com/NixOS/nixpkgs/issues/420462
