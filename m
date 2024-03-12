From: "Djabx" <Djabx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filezilla: 3.66.4 -> 3.66.5
Date: Tue, 12 Mar 2024 10:57:26 +0000
Message-ID: <294481.c1991365223@nixpkgs.nixlore.dev>
In-Reply-To: <294481@nixpkgs.nixlore.dev>
References: <294481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294481#issuecomment-1991365223
X-GitHub-Login: Djabx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi !

I've got an issue here:

```
# nixos-rebuild build --upgrade
unpacking channels...
building Nix...
building the system configuration...
these 22 derivations will be built:
  /nix/store/fyckd1rhcrcg0xk3vazraahbh1gvmbs9-filezilla-3.66.5.drv
 [...]
building '/nix/store/fyckd1rhcrcg0xk3vazraahbh1gvmbs9-filezilla-3.66.5.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/g67qdbczwmyk7wfmcfjf8xdlsxhxrb1n-FileZilla_3.66.5_src.tar.xz
source root is filezilla-3.66.5
setting SOURCE_DATE_EPOCH to timestamp 1707300536 of file filezilla-3.66.5/locales/filezilla.pot
Running phase: patchPhase
Running phase: autoreconfPhase
[...]
config.status: executing libtool commands
checking pkg-config is at least version 0.9.0... yes
checking for libfilezilla >= 0.46.0... no
configure: error: libfilezilla not found: Requested 'libfilezilla >= 0.46.0' but version of libfilezilla is 0.45.0
You may find new versions of libfilezilla at https://lib.filezilla-project.org/. You can download it from https://lib.filezilla-project.org/
error: builder for '/nix/store/fyckd1rhcrcg0xk3vazraahbh1gvmbs9-filezilla-3.66.5.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/mdigw539xbh2rwmbmw06js8d2pcmn99i-filezilla-3.66.5_fish-completions.drv' failed to build
[...]
```

But I can see the commit of the lib 38f9eeed0ec3
So I'm not really sure what is the issue here.
