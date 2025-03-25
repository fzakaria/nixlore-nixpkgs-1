From: "brianmcgillion" <brianmcgillion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: copilot-language-server: copilot-language-server fails to lauch
Date: Tue, 25 Mar 2025 04:14:47 +0000
Message-ID: <391730.c2750027595@nixpkgs.nixlore.dev>
In-Reply-To: <391730@nixpkgs.nixlore.dev>
References: <391730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391730#issuecomment-2750027595
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arunoruto sorry for the late reply. i missed this. This seems to solve the issue.

```
copilot-language-server> Running phase: unpackPhase
copilot-language-server> unpacking source archive /nix/store/q95b49ky0wziz6jcnhk213dsva62ap8c-source
copilot-language-server> source root is source
copilot-language-server> Running phase: patchPhase
copilot-language-server> Running phase: updateAutotoolsGnuConfigScriptsPhase
copilot-language-server> Running phase: configurePhase
copilot-language-server> no configure script, doing nothing
copilot-language-server> Running phase: buildPhase
copilot-language-server> no Makefile or custom buildPhase, doing nothing
copilot-language-server> Running phase: installPhase
copilot-language-server> Running phase: fixupPhase
copilot-language-server> shrinking RPATHs of ELF executables and libraries in /nix/store/wr003qv1nl51x4mqc9sq7j0nxql97kqy-copilot-language-server-1.280.0
copilot-language-server> shrinking /nix/store/wr003qv1nl51x4mqc9sq7j0nxql97kqy-copilot-language-server-1.280.0/bin/copilot-language-server
copilot-language-server> checking for references to /build/ in /nix/store/wr003qv1nl51x4mqc9sq7j0nxql97kqy-copilot-language-server-1.280.0...
copilot-language-server> patching script interpreter paths in /nix/store/wr003qv1nl51x4mqc9sq7j0nxql97kqy-copilot-language-server-1.280.0
copilot-language-server-fhsenv-rootfs> copying path '/nix/store/k65h0q7cynj775zgvb01rf92grsm79v6-bash-interactive-5.2p37-man' from 'https://cache.nixos.org'...
copilot-language-server-fhsenv-rootfs> copying path '/nix/store/bvvcfmy67lzrs8974srajiaq9mnb1b4i-fhsenv-ensure-gsettings-schemas-directory' from 'https://cache.nixos.org'...
copilot-language-server-fhsenv-rootfs> copying path '/nix/store/kqj6vvxdfwwzg7d0n7drzz7vm3fjickg-less-668-man' from 'https://cache.nixos.org'...
copilot-language-server-fhsenv-rootfs> copying path '/nix/store/rcbqaf8kqd1v72m0bzvwn04bia57q9pw-bash-interactive-5.2p37' from 'https://cache.nixos.org'...
copilot-language-server-fhsenv-rootfs> copying path '/nix/store/vkyziwdm4w5fbh6s5kwynfw9x0q2v2d8-fhs-rootfs-bulder' from 'https://cache.nixos.org'...
copilot-language-server-fhsenv-rootfs> copying path '/nix/store/6v6l62h04v5fkay4pjzrnxykqpyykq7q-jq-1.7.1-dev' from 'https://cache.nixos.org'...
copilot-language-server-fhsenv-rootfs> copying path '/nix/store/8k8is87fhiirb8h9ldcjmv839rlp1ygb-ldconfig' from 'https://cache.nixos.org'...
copilot-language-server-fhsenv-rootfs> copying path '/nix/store/3pqkyqccv31cz1kx761yszjscfaswrg1-less-668' from 'https://cache.nixos.org'...
copilot-language-server-fhsenv-rootfs> structuredAttrs is enabled


1.280.0
```
