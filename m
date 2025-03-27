From: "not-mln" <not-mln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: golangci-lint-langserver
Date: Thu, 27 Mar 2025 05:49:35 +0000
Message-ID: <393619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393619
X-GitHub-Login: not-mln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Please select a version.

### Steps to reproduce

![Image](https://github.com/user-attachments/assets/4846005f-d590-4a1d-b665-f7f0532bcdee)

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
[mln@pc:/etc/nixos]$ sudo nixos-rebuild switch
building the system configuration...
error: builder for '/nix/store/l99i6f42f28wwqrjlj7c63pikgjh3srv-golangci-lint-langserver-0.0.10.drv' failed with exit code 1;
       last 25 log lines:
       >             +  {
       >             +                Severity: 1,
       >             +             Message:  "Error: unknown flag: --out-format\nFailed executing command with error: unknown flag: --out-format\n",
       >             +        },
       >               }
       >     --- FAIL: TestLangHandler_lint_Integration/nested_directories_in_rootDir (0.05s)
       >         handler_test.go:181: lint() mismatch (-want +got):
       >               []main.Diagnostic{
       >             -  {
       >             -                Range: main.Range{
       >             -                       Start: main.Position{Line: 3, Character: 4},
       >             -                     End:   main.Position{Line: 3, Character: 4},
       >             -             },
       >             -               Severity: 2,
       >             -             Source:   &"unused",
       >             -             Message:  "unused: var `bar` is unused",
       >             -         },
       >             +       {
       >             +                Severity: 1,
       >             +             Message:  "Error: unknown flag: --out-format\nFailed executing command with error: unknown flag: --out-format\n",
       >             +        },
       >               }
       > FAIL
       > FAIL github.com/nametake/golangci-lint-langserver    0.324s
       > FAIL
       For full logs, run 'nix log /nix/store/l99i6f42f28wwqrjlj7c63pikgjh3srv-golangci-lint-langserver-0.0.10.drv'.
error: 1 dependencies of derivation '/nix/store/hjmrqnj6krms9ss4i8rp30fm0pwsw53y-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1iapg38i6w1fy17wn14fxfdxwsl7vy7k-nixos-system-pc-25.05.20250325.698214a.drv' failed to build
```

### Additional context

_No response_

### System metadata

Nixos unstable

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/393619
