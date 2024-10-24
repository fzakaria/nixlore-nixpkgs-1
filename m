From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpu-screen-recorder{-,gtk}: 4.2.1 -> 4.2.3
Date: Thu, 24 Oct 2024 14:07:11 +0000
Message-ID: <349665.c2435397756@nixpkgs.nixlore.dev>
In-Reply-To: <349665@nixpkgs.nixlore.dev>
References: <349665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349665#issuecomment-2435397756
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 349665 --extra-nixpkgs-config '{ allowAliases = false; allowBroken = false; allowUnfree = true; checkMeta = true; cudaSupport = true; cudaCapabilities = [ "7.5" ]; }'`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- gpu-screen-recorder
- gpu-screen-recorder-gtk

Log
```console
error: builder for '/nix/store/n8pmgmslmwdwn50cahn2hgml5k5wqa43-gpu-screen-recorder-gtk.git.4.2.3.tar.gz.drv' failed with exit code 1;
       last 9 log lines:
       > error checking the existence of https://tarballs.nixos.org//sha256-pMUjglgRM51hjPbt6VP0aqM0oo7IiyPXTY/kLwwdR/k=:
       > curl: (77) error setting certificate file: /nix/store/h8qhspg7pml84z8s4ghrhmx6m77rs161-nss-cacert-3.104/etc/ssl/certs/ca-bundle.crt
       >
       > trying https://dec05eba.com/snapshot/gpu-screen-recorder-gtk.git.4.2.3.tar.gz
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (77) error setting certificate file: /nix/store/h8qhspg7pml84z8s4ghrhmx6m77rs161-nss-cacert-3.104/etc/ssl/certs/ca-bundle.crt
       > error: cannot download gpu-screen-recorder-gtk.git.4.2.3.tar.gz from any mirror
       For full logs, run 'nix log /nix/store/n8pmgmslmwdwn50cahn2hgml5k5wqa43-gpu-screen-recorder-gtk.git.4.2.3.tar.gz.drv'.
error: builder for '/nix/store/0dcrnx298mm4939qpmhb2x2qf61bfkd7-gpu-screen-recorder.git.4.2.3.tar.gz.drv' failed with exit code 1;
       last 9 log lines:
       > error checking the existence of https://tarballs.nixos.org//sha256-M2bk1WwLlbwspEoPIRMix17ihi72UuRWwiKBdPfim2M=:
       > curl: (77) error setting certificate file: /nix/store/h8qhspg7pml84z8s4ghrhmx6m77rs161-nss-cacert-3.104/etc/ssl/certs/ca-bundle.crt
       >
       > trying https://dec05eba.com/snapshot/gpu-screen-recorder.git.4.2.3.tar.gz
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (77) error setting certificate file: /nix/store/h8qhspg7pml84z8s4ghrhmx6m77rs161-nss-cacert-3.104/etc/ssl/certs/ca-bundle.crt
       > error: cannot download gpu-screen-recorder.git.4.2.3.tar.gz from any mirror
       For full logs, run 'nix log /nix/store/0dcrnx298mm4939qpmhb2x2qf61bfkd7-gpu-screen-recorder.git.4.2.3.tar.gz.drv'.
error: 1 dependencies of derivation '/nix/store/faz9bvgi2i9c8ga5hlaclw2wdgn3sr63-gpu-screen-recorder-4.2.3.drv' failed to build
error: 2 dependencies of derivation '/nix/store/mw923sydxhscy1nmpd1m864rv3jfzyq7-gpu-screen-recorder-gtk-4.2.3.drv' failed to build
error: 2 dependencies of derivation '/nix/store/nhsakc07bk35fjr8vzqrj8bj8j7gjfil-review-shell.drv' failed to build
```
