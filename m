From: "mtroberts" <mtroberts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mokuro: AttributeError: module 'numpy' has no attribute 'bool8'. Did you mean: 'bool'?
Date: Sat, 08 Feb 2025 14:49:46 +0000
Message-ID: <380380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380380
X-GitHub-Login: mtroberts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Attempting to run software gives AttributeError: module 'numpy' has no attribute 'bool8'. Did you mean: 'bool'?

### Steps to reproduce

1. run mokuro /path/to/manga/vol1

### Expected behaviour

Software runs without error

### Screenshots

_No response_

### Relevant log output
```console
Traceback (most recent call last):
  File "/nix/store/k9vxy4j9alm0dddnvm4wq5hn7d18nkvb-mokuro-0.2.1/bin/.mokuro-wrapped", line 6, in <module>
    from mokuro.__main__ import main
  File "/nix/store/k9vxy4j9alm0dddnvm4wq5hn7d18nkvb-mokuro-0.2.1/lib/python3.12/site-packages/mokuro/__init__.py", line 3, in <module>
    from mokuro.manga_page_ocr import MangaPageOcr as MangaPageOcr
  File "/nix/store/k9vxy4j9alm0dddnvm4wq5hn7d18nkvb-mokuro-0.2.1/lib/python3.12/site-packages/mokuro/manga_page_ocr.py", line 7, in <module>
    from comic_text_detector.inference import TextDetector
  File "/nix/store/k9vxy4j9alm0dddnvm4wq5hn7d18nkvb-mokuro-0.2.1/lib/python3.12/site-packages/comic_text_detector/inference.py", line 14, in <module>
    from comic_text_detector.utils.io_utils import imread, imwrite, find_all_imgs, NumpyEncoder
  File "/nix/store/k9vxy4j9alm0dddnvm4wq5hn7d18nkvb-mokuro-0.2.1/lib/python3.12/site-packages/comic_text_detector/utils/io_utils.py", line 11, in <module>
    NP_BOOL_TYPES = (np.bool_, np.bool8)
                               ^^^^^^^^
  File "/nix/store/1g7fmqnc7ashj2m9ary5dr19qax22j4d-python3.12-numpy-2.2.2/lib/python3.12/site-packages/numpy/__init__.py", line 414, in __getattr__
    raise AttributeError("module {!r} has no attribute "
AttributeError: module 'numpy' has no attribute 'bool8'. Did you mean: 'bool'?
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.9-xanmod1, NixOS, 25.05 (Warbler), 25.05.20250207.a3eaf5e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/yw0fhl1cpdi221zhbx2pgi05ykqz636d-source`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/380380
