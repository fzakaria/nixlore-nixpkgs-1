From: "fastfailures" <fastfailures@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: tandoor-recipes
Date: Mon, 10 Mar 2025 18:04:28 +0000
Message-ID: <388769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388769
X-GitHub-Login: fastfailures
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Steps to reproduce

Add `services.tandoor-recipes.enable = true;` to the configuration.

I'm using colmena to build/deploy the configuration, but I suppose it should have no impact on the problem

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
Failed to complete requested operation - Last 1 lines of logs:
 failure) Child process exited with error code: 1
Failed to build vsapps - Last 20 lines of logs:
  stderr)        >         )
  stderr)        >
  stderr)        > test/integration/test_quickstart_templates_non_strict.py:48:
  stderr)        > _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
  stderr)        > test/integration/__init__.py:72: in run_scenarios
  stderr)        >     self.assertEqual(
  stderr)        > E   AssertionError: 14 != 12 : Expected 12 exit code, got 14 on test/fixtures/templates/quickstart/openshift.yaml
  stderr)        > =========================== short test summary info ============================
  stderr)        > FAILED test/integration/test_quickstart_templates.py::TestQuickStartTemplates::test_templates - AssertionError: Lists differ: [{'Fi[7959 chars]d': 'a558f797-c06f-58d4-92f3...
  stderr)        > FAILED test/integration/test_quickstart_templates_non_strict.py::TestQuickStartTemplates::test_module_integration - AssertionError: expected call not found.
  stderr)        > FAILED test/integration/test_quickstart_templates_non_strict.py::TestQuickStartTemplates::test_templates - AssertionError: 14 != 12 : Expected 12 exit code, got 14 on test/fixtures/t...
  stderr)        > =========== 3 failed, 1675 passed, 9 deselected in 63.31s (0:01:03) ============
  stderr)        For full logs, run 'nix log /nix/store/nvifbl5idzm07ydqfnrnsx8qvdw81d4j-python3.11-cfn-lint-1.18.1.drv'.
  stderr) error: 1 dependencies of derivation '/nix/store/hhh1v71drwawqx24q7ny18d6qgq7ccwb-python3.11-moto-5.0.18.drv' failed to build
  stderr) error: 1 dependencies of derivation '/nix/store/9b4aqv660fb9lwxgbwzwd26ha58w7mvc-python3.11-django-storages-1.14.4.drv' failed to build
  stderr) error: 1 dependencies of derivation '/nix/store/k34a1pb2a964bijqkk0j23y6br42cwih-unit-tandoor-recipes.service.drv' failed to build
  stderr) error: 1 dependencies of derivation '/nix/store/q1x1ya10sh8rjz4cwihbn0pv339x74mf-system-units.drv' failed to build
  stderr) error: 1 dependencies of derivation '/nix/store/c0fbklfp2jc36d1ngbn8zaicjw8pmy5d-etc.drv' failed to build
  stderr) error: 1 dependencies of derivation '/nix/store/lwjqxd7ms1wl5nnh899zbn4cdlxdzs88-nixos-system-vsapps-24.11pre-git.drv' failed to build
 failure) Child process exited with error code: 1
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.80, NixOS, 24.11 (Vicuna), 24.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@ambroisie 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/388769
