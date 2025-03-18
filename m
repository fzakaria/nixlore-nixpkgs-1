From: "donvini94" <donvini94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] add pyecore python package
Date: Tue, 18 Mar 2025 18:18:34 +0000
Message-ID: <391036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391036
X-GitHub-Login: donvini94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I packaged this python package and this is the first package I packed and try to contribute. 

I wasn't really sure if I needed propagatedBuildInputs  or buildInputs, both seem to work. 

I tested with, but also unsure about how to go about this. 
```
nix-build -A python3Packages.pyecore
nix-shell -I nixpkgs=. -p python3Packages.pyecore --run "python -c 'import pyecore'"
```

- Built on platform(s)
  - [ x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`

- [x ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/391036
base-commit: 7df90d8a717aa4ff38576fb974dcd906f64e4965
