From: "peedrr" <peedrr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: aider-chat: missing `/help` (among others?)
Date: Wed, 05 Mar 2025 15:29:18 +0000
Message-ID: <387315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387315
X-GitHub-Login: peedrr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Hi @happysalada 

Firstly, thank you so much for setting up/maintaining this package. I hugely appreciate your efforts.

I'm just starting out on my journey with Aider. I will probably need to make heavy use of the `/help` function! Currently it is not available for reasons which you will probably be more familiar with than I could ever hope to be 🙇 

If I can be of any assistance in getting the necessary pieces in place, please shout. It would be a great way for me to learn some more Nix!


### Steps to reproduce

Within aider:
```
> /help Why doesn't the help command work on NixOS?                                                                       

To use interactive /help you need to install the help extras

/nix/store/26yi95240650jxp5dj78xzch70i1kzlz-python3-3.12.9/bin/python3.12 -m pip install --upgrade --upgrade-strategy 
only-if-needed 'aider-chat[help]' --extra-index-url https://download.pytorch.org/whl/cpu
Run pip install? (Y)es/(N)o [Yes]:  
```

### Expected behaviour

AI-assisted help with Aider

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

FYI, I've noticed there are a couple of similar, existing issues. None relating to `/help` specifically, although obviously related to missing features.

[browser](https://github.com/NixOS/nixpkgs/issues/367141)

[Amazon Bedrock](https://github.com/NixOS/nixpkgs/issues/386749)

The `/help` command obviously feels a bit more _fundamental_ to Aider's general usage, hence "bug" rather than "feature request". But I'm linking those other issues for your visibility as it doesn't seem that you were tagged you in them.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.14, NixOS, 25.05 (Warbler), 25.05.20250218.73cf49b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(pete): `""`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/kdynjy1mbgkdg4p196v9gx6ljpf7q4nk-source`

### Notify maintainers

@happysalada 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/387315
