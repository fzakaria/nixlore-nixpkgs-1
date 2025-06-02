From: "toimine" <toimine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?decent-sampler:_ardour_won=E2=80=99t_import_it?=
Date: Mon, 02 Jun 2025 10:50:20 +0000
Message-ID: <413200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413200
X-GitHub-Login: toimine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Ardour detects it, but it has an error when importing it. Here’s what Plugin Manager says:
`VST3 module-path '/nix/store/nj3zgpcafyqgskwhj74859gh33jcxhdl-system-path/lib/vst3/DecentSampler.vst3/Contents/x86_64-linux/DecentSampler.so'
[Info]: Scanning: /nix/store/nj3zgpcafyqgskwhj74859gh33jcxhdl-system-path/lib/vst3/DecentSampler.vst3
[ERROR]: Could not load VST3 plugin '/nix/store/nj3zgpcafyqgskwhj74859gh33jcxhdl-system-path/lib/vst3/DecentSampler.vst3/Contents/x86_64-linux/DecentSampler.so': libfreetype.so.6: cannot open shared object file: No such file or directory
Cannot load VST3 module: '/nix/store/nj3zgpcafyqgskwhj74859gh33jcxhdl-system-path/lib/vst3/DecentSampler.vst3/Contents/x86_64-linux/DecentSampler.so'
Scan Failed.`

### Steps to reproduce

1. Put ardour and decent-sampler in your environment.systemPackages
2. Set up environment variable magic as per https://nixos.wiki/wiki/Audio_production
3. Open Ardour, check the Plugin Manager (it’s in the Window menu)

### Expected behaviour

Its status would be OK and you’d be able to add tracks using it

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.29, NixOS, 25.05 (Warbler), 25.05beta802025.cd2812de55cf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/wnaqz8k32hr16560yayvij25a6z5nvwf-nixos-25.05/nixos`

### Notify maintainers

Not sure which side the bug is on, so I’ll ping maintainers of both packages just in case:
@adam248 @chewblacka (decent-sampler)
@magnetophon @mitchmindtree (ardour)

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
GitHub: https://github.com/NixOS/nixpkgs/issues/413200
