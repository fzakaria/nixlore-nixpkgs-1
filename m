From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Alpaca: Kokoro support
Date: Sun, 01 Jun 2025 23:33:22 +0000
Message-ID: <413074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413074
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Alpaca has support for TTS, using Kokoro, but Alpaca complains about it not finding the python module.



### Steps to reproduce

1. Open Alpaca
2. Either generate a conversation or use an already existing one
3. Click on the message menu
4. Click on the speaker icon
5. Notice that nothing happens beyond a loading icon

### Expected behaviour

The TTS model is downloaded and the message is read aloud.

### Screenshots

_No response_

### Relevant log output

```console
Exception in thread Thread-13 (run):
com.jeffser.Alpaca.desktop[29792]: Traceback (most recent call last):
com.jeffser.Alpaca.desktop[29792]:   File "/nix/store/8w718rm43x7z73xhw9d6vh8s4snrq67h-python3-3.12.10/lib/python3.12/threading.py", line 1075, in _bootstrap_inner
com.jeffser.Alpaca.desktop[29792]:     self.run()
com.jeffser.Alpaca.desktop[29792]:   File "/nix/store/8w718rm43x7z73xhw9d6vh8s4snrq67h-python3-3.12.10/lib/python3.12/threading.py", line 1012, in run
com.jeffser.Alpaca.desktop[29792]:     self._target(*self._args, **self._kwargs)
com.jeffser.Alpaca.desktop[29792]:   File "/nix/store/akyni2304ki9q2grxn3fbvlxwv2pg7y0-alpaca-6.0.5/share/Alpaca/alpaca/custom_widgets/message_widget.py", line 604, in run
com.jeffser.Alpaca.desktop[29792]:     from kokoro import KPipeline
com.jeffser.Alpaca.desktop[29792]: ModuleNotFoundError: No module named 'kokoro'
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.7-zen1, NixOS, 25.11 (Xantusia), 25.11.20250531.910796c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/dax78flrvcdir20swzlcm64va09nh5x8-source`


### Notify maintainers

@Aleksanaa @Gliczy 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/413074
