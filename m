From: "DarkReaperBoy" <DarkReaperBoy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: john-rolling-2404 in nixos bulding doesn't compile
Date: Sat, 22 Feb 2025 14:33:00 +0000
Message-ID: <384257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384257
X-GitHub-Login: DarkReaperBoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

unpacking 1 channels...
building the system configuration...
evaluation warning: The option `services.xserver.xkbVariant' defined in `/nix/store/944rr2qay8jpgw1q9w30yr74iif0v7w3-source/configuration.nix' has been renamed to `services.xserver.xkb.variant'.
evaluation warning: The option `services.xserver.layout' defined in `/nix/store/944rr2qay8jpgw1q9w30yr74iif0v7w3-source/configuration.nix' has been renamed to `services.xserver.xkb.layout'.
evaluation warning: The option `services.xserver.displayManager.sddm.enable' defined in `/nix/store/944rr2qay8jpgw1q9w30yr74iif0v7w3-source/configuration.nix' has been renamed to `services.displayManager.sddm.enable'.
evaluation warning: The option `services.xserver.displayManager.autoLogin' defined in `/nix/store/944rr2qay8jpgw1q9w30yr74iif0v7w3-source/configuration.nix' has been renamed to `services.displayManager.autoLogin'.
evaluation warning: The option `hardware.pulseaudio' defined in `/nix/store/944rr2qay8jpgw1q9w30yr74iif0v7w3-source/configuration.nix' has been renamed to `services.pulseaudio'.
evaluation warning: The option `hardware.opengl.driSupport32Bit' defined in `/nix/store/944rr2qay8jpgw1q9w30yr74iif0v7w3-source/configuration.nix' has been renamed to `hardware.graphics.enable32Bit'.
evaluation warning: The option `hardware.opengl.enable' defined in `/nix/store/944rr2qay8jpgw1q9w30yr74iif0v7w3-source/configuration.nix' has been renamed to `hardware.graphics.enable'.
evaluation warning: You have set virtualisation.docker.enableNvidia. This option is deprecated, please set hardware.nvidia-container-toolkit.enable instead.
error: builder for '/nix/store/91a2rjy04axkbnyk1rg3z0ndgxsz8n3h-john-rolling-2404.drv' failed with exit code 1;
       last 25 log lines:
       > wrapping `/nix/store/dfcngwbbm2sayfnc1a9ff9vik3aph37c-john-rolling-2404/bin/sense2john.py'...
       > Rewriting #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python to #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8
       > wrapping `/nix/store/dfcngwbbm2sayfnc1a9ff9vik3aph37c-john-rolling-2404/bin/signal2john.py'...
       > Rewriting #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python to #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8
       > wrapping `/nix/store/dfcngwbbm2sayfnc1a9ff9vik3aph37c-john-rolling-2404/bin/sipdump2john.py'...
       > Rewriting #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python to #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8
       > wrapping `/nix/store/dfcngwbbm2sayfnc1a9ff9vik3aph37c-john-rolling-2404/bin/ssh2john.py'...
       > Rewriting #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python to #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8
       > wrapping `/nix/store/dfcngwbbm2sayfnc1a9ff9vik3aph37c-john-rolling-2404/bin/sspr2john.py'...
       > Rewriting #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python to #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8
       > wrapping `/nix/store/dfcngwbbm2sayfnc1a9ff9vik3aph37c-john-rolling-2404/bin/staroffice2john.py'...
       > Rewriting #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python to #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8
       > wrapping `/nix/store/dfcngwbbm2sayfnc1a9ff9vik3aph37c-john-rolling-2404/bin/strip2john.py'...
       > Rewriting #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python3 to #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8
       > wrapping `/nix/store/dfcngwbbm2sayfnc1a9ff9vik3aph37c-john-rolling-2404/bin/telegram2john.py'...
       > Rewriting #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python3 to #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8
       > wrapping `/nix/store/dfcngwbbm2sayfnc1a9ff9vik3aph37c-john-rolling-2404/bin/tezos2john.py'...
       > Rewriting #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python to #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8
       > wrapping `/nix/store/dfcngwbbm2sayfnc1a9ff9vik3aph37c-john-rolling-2404/bin/truecrypt2john.py'...
       > Rewriting #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python to #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8
       > wrapping `/nix/store/dfcngwbbm2sayfnc1a9ff9vik3aph37c-john-rolling-2404/bin/vmx2john.py'...
       > Rewriting #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python3 to #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8
       > wrapping `/nix/store/dfcngwbbm2sayfnc1a9ff9vik3aph37c-john-rolling-2404/bin/zed2john.py'...
       > ERROR: noBrokenSymlinks: the symlink /nix/store/dfcngwbbm2sayfnc1a9ff9vik3aph37c-john-rolling-2404/share/doc/john/README points to a missing target /nix/store/dfcngwbbm2sayfnc1a9ff9vik3aph37c-john-rolling-2404/share/doc/README.md
       > ERROR: noBrokenSymlinks: found 1 dangling symlinks and 0 reflexive symlinks
       For full logs, run 'nix log /nix/store/91a2rjy04axkbnyk1rg3z0ndgxsz8n3h-john-rolling-2404.drv'.
error: 1 dependencies of derivation '/nix/store/y0nglpdyn795qvi7jscc8w87ydal0k8p-wifite2-2.7.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hkvwpkq29c7567c2y864ri7gfr5y6p7v-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/15gyrqd2x1v38biy7b3334rpcmd7saiv-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/0nf9sq84dwnldr2hfndq1i5966ys020d-wifite2-2.7.0_fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rw2bsidilzrbbi3rc24msv7p0issjg28-nixos-system-nixos-25.05.20250218.73cf49b.drv' failed to build


### Steps to reproduce

add john into configuration.nix

### Expected behaviour

for it to compile, lol

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

nako@nixos /e/nixos [1]> nix-shell -p nix-info --run "nix-info -m"                                                   (base) 
 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.2, NixOS, 25.05 (Warbler), 25.05.20250215.8bb3716`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/mxnwc7l3qhmb462idjbzvn9jr9yip0pl-source`


### Notify maintainers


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
GitHub: https://github.com/NixOS/nixpkgs/issues/384257
