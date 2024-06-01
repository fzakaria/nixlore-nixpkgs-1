From: "Armael" <Armael@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: poezio: "ModuleNotFoundError: No module named 'pkg_resources'"
Date: Sat, 01 Jun 2024 22:42:50 +0000
Message-ID: <316531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316531
X-GitHub-Login: Armael
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

After installing `poezio`, running it produces:
```
Traceback (most recent call last):
  File "/nix/store/kwz6zx1n7wswly53ahc7saz426xrqlx6-poezio-0.13.1/bin/.poezio-wrapped", line 9, in <module>
    sys.exit(run())
             ^^^^^
  File "/nix/store/kwz6zx1n7wswly53ahc7saz426xrqlx6-poezio-0.13.1/lib/python3.11/site-packages/poezio/__main__.py", line 8, in run
    main()
  File "/nix/store/kwz6zx1n7wswly53ahc7saz426xrqlx6-poezio-0.13.1/lib/python3.11/site-packages/poezio/poezio.py", line 82, in main
    from poezio import config
  File "/nix/store/kwz6zx1n7wswly53ahc7saz426xrqlx6-poezio-0.13.1/lib/python3.11/site-packages/poezio/config.py", line 17, in <module>
    import pkg_resources
ModuleNotFoundError: No module named 'pkg_resources'
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/316531
