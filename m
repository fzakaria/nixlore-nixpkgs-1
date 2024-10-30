From: "Freed-Wu" <Freed-Wu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3.12-keyring-pass
Date: Wed, 30 Oct 2024 17:48:10 +0000
Message-ID: <352426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352426
X-GitHub-Login: Freed-Wu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

### Build log
```
Running phase: pythonCatchConflictsPhase
Traceback (most recent call last):
  File "/nix/store/ycp9b1sllqhkj4rlcmrhppw8919hf9h5-python3.12-keyring-25.4.0/bin/.keyring-wrapped", line 9, in <module>
    sys.exit(main())
             ^^^^^^
  File "/nix/store/ycp9b1sllqhkj4rlcmrhppw8919hf9h5-python3.12-keyring-25.4.0/lib/python3.12/site-packages/keyring/cli.py", line 219, in main
    return cli.run(argv)
           ^^^^^^^^^^^^^
  File "/nix/store/ycp9b1sllqhkj4rlcmrhppw8919hf9h5-python3.12-keyring-25.4.0/lib/python3.12/site-packages/keyring/cli.py", line 120, in run
    return method()
           ^^^^^^^^
  File "/nix/store/ycp9b1sllqhkj4rlcmrhppw8919hf9h5-python3.12-keyring-25.4.0/lib/python3.12/site-packages/keyring/cli.py", line 132, in do_get
    getattr(self, f'_emit_{self.output_format}')(credential)
  File "/nix/store/ycp9b1sllqhkj4rlcmrhppw8919hf9h5-python3.12-keyring-25.4.0/lib/python3.12/site-packages/keyring/cli.py", line 140, in _emit_plain
    if credential.username:
       ^^^^^^^^^^^^^^^^^^^
  File "/nix/store/ycp9b1sllqhkj4rlcmrhppw8919hf9h5-python3.12-keyring-25.4.0/lib/python3.12/site-packages/keyring/credentials.py", line 39, in username
    raise ValueError("Anonymous credential has no username")
ValueError: Anonymous credential has no username
```
### Additional context

### Notify maintainers

@lovek323
@dotlambda

### Metadata

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/352426
