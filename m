From: "TheFadingOne" <TheFadingOne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: slade
Date: Thu, 27 Mar 2025 14:19:08 +0000
Message-ID: <374878.c2758233431@nixpkgs.nixlore.dev>
In-Reply-To: <374878@nixpkgs.nixlore.dev>
References: <374878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374878#issuecomment-2758233431
X-GitHub-Login: TheFadingOne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was the wxwidgets build failure fixed? Because that also happens for me.

```
error: builder for '/nix/store/7v3ahlms50z61vhbbdyzhgj8r17c8q79-wxwidgets-3.2.6.drv' failed with exit code 1;
       last 15 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/xn88dcb93mwy7lj33k1lg2fljgkfbzcr-source
       > source root is source
       > Running phase: patchPhase
       > applying patch /nix/store/zmh3sbj1mj617lr6q8npzd026skyrs03-425d9455e8307c1267a79d47d77e3dafeb4d86de.patch
       > patching file include/wx/arrstr.h
       > patching file include/wx/defs.h
       > Reversed (or previously applied) patch detected!  Assume -R? [n]
       > Apply anyway? [n]
       > Skipping patch.
       > 1 out of 1 hunk ignored -- saving rejects to file include/wx/defs.h.rej
       > patching file include/wx/dynarray.h
       > patching file interface/wx/arrstr.h
       > patching file interface/wx/dynarray.h
       > patching file tests/arrays/arrays.cpp
       For full logs, run 'nix log /nix/store/7v3ahlms50z61vhbbdyzhgj8r17c8q79-wxwidgets-3.2.6.drv'.
error: 1 dependencies of derivation '/nix/store/bhp58yqllz61hr7x1r2hqy66m2l5ww51-slade-3.2.5.drv' failed to build
```

### Nix-Info
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.78, NixOS, 24.11 (Vicuna), 24.11.20250219.36864ed`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/snhf9248vvhvaz8sfjsn9n1h2wlhv4f8-source`
