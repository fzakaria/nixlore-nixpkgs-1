From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: QGIS: Couldn't load SIP module.
Date: Sat, 15 Mar 2025 11:58:49 +0000
Message-ID: <390113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390113
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Latest QGIS throws following error message during the start.


### Steps to reproduce

nix-build -A qgis
./result/bin/qgis

### Expected behaviour

QGIS should start without any error message

### Screenshots

_No response_

### Relevant log output

```console
Couldn't load SIP module.
Python support will be disabled.


Traceback (most recent call last):
  File "", line 1, in 
  File "/nix/store/qllrn54x6qlpkgjasmlfp5fy55qswh92-qgis-unwrapped-3.42.0/share/qgis/python/qgis/__init__.py", line 85, in 
    import qgis.gui
  File "/nix/store/qllrn54x6qlpkgjasmlfp5fy55qswh92-qgis-unwrapped-3.42.0/share/qgis/python/qgis/gui/__init__.py", line 25, in 
    from qgis._gui import *
RuntimeError: the sip module implements API v12.0 to v12.15 but the qgis._gui module requires API v12.16


Python version:
3.12.9 (main, Feb  4 2025, 14:38:38) [GCC 14.2.1 20241116]

QGIS version:
3.42.0-Münster 'Münster', exported

Python path:
['/nix/store/qllrn54x6qlpkgjasmlfp5fy55qswh92-qgis-unwrapped-3.42.0/share/qgis/python', '/home/imincik/.local/share/QGIS/QGIS3/profiles/default/python', '/home/imincik/.local/share/QGIS/QGIS3/profiles/default/python/plugins', '/nix/store/qllrn54x6qlpkgjasmlfp5fy55qswh92-qgis-unwrapped-3.42.0/share/qgis/python/plugins', '/nix/store/gqxx745d9ca3d4ifa9q8liawvcd5rag1-python3.12-chardet-5.2.0/lib/python3.12/site-packages', '/nix/store/ds9d4lj7dxrxk2zv6m1dzq5z6szzf617-gdal-3.10.2/lib/python3.12/site-packages', '/nix/store/s0hgb8vvbidkjwfj7hlgglsb4nsd03va-python3.12-jinja2-3.1.5/lib/python3.12/site-packages', '/nix/store/3xginhjag3qgcbcgq6shkmwgvpf6f7bk-python3.12-markupsafe-3.0.2/lib/python3.12/site-packages', '/nix/store/q4x83jxjxzp5nbng9n4659pxnjygni69-python3.12-numpy-2.2.2/lib/python3.12/site-packages', '/nix/store/l05ips2kcc36s3dhd13zr61gbk4k3brq-python3.12-owslib-0.32.1/lib/python3.12/site-packages', '/nix/store/f5skzv70ycpn3ag072q1ybklnd8phs8n-python3.12-lxml-5.3.0/lib/python3.12/site-packages', '/nix/store/w7p9gl3i6lvwh8q5782v9jk10cqrdqif-python3.12-python-dateutil-2.9.0.post0/lib/python3.12/site-packages', '/nix/store/i896wri6vz5zlac83zgngwm22hjc53ya-python3.12-six-1.17.0/lib/python3.12/site-packages', '/nix/store/y275sqqcm4kv13npxghqyq233mjrj4gh-python3.12-pyyaml-6.0.2/lib/python3.12/site-packages', '/nix/store/2ww8as8911qcjg203ns2ww31d0avwlag-python3.12-requests-2.32.3/lib/python3.12/site-packages', '/nix/store/3xyvaa1gqzp95jkgcfq6bn9wrcnpc12k-python3.12-brotlicffi-1.1.0.0/lib/python3.12/site-packages', '/nix/store/6bxblx9z1mja3hyyrjxq5hkm57g2rfss-python3.12-cffi-1.17.1/lib/python3.12/site-packages', '/nix/store/yxgsc2l6mhkls2n1hgh3pi3g9jzvgivz-python3.12-pycparser-2.22/lib/python3.12/site-packages', '/nix/store/is4f30574z86pc0b116dzi0xk5hw35rl-python3.12-certifi-2024.12.14/lib/python3.12/site-packages', '/nix/store/aapm9v1kbbjllcjd10bmpbyjfixiy9z1-python3.12-charset-normalizer-3.4.1/lib/python3.12/site-packages', '/nix/store/wzxvj6vs6diwa9nv2m4c0l6wpri3j172-python3.12-idna-3.10/lib/python3.12/site-packages', '/nix/store/98h3b4igw2qc8hc5ybsybhgvy9mi6x6b-python3.12-urllib3-2.3.0/lib/python3.12/site-packages', '/nix/store/gvy63zd01i051kdgsznwk25m03mr13kv-python3.12-psycopg2-2.9.10/lib/python3.12/site-packages', '/nix/store/0wzmv1hid3p5zmm7ync9161cv5n6qlsl-python3.12-pygments-2.19.1/lib/python3.12/site-packages', '/nix/store/f6yx0b361431adgmc48hnp36bfl9pzvm-python3.12-pyqt5-5.15.10/lib/python3.12/site-packages', '/nix/store/3x4sd55dwcpwk88b718qwwpl7mac71jg-python3.12-pyqt-builder-1.17.2/lib/python3.12/site-packages', '/nix/store/ksb6wpllcgnnb22zp19i5d47wlkg7r3i-python3.12-packaging-24.2/lib/python3.12/site-packages', '/nix/store/08qszqm3avi0v25bbv0jixm49scl6qc7-python3.12-sip-6.9.1/lib/python3.12/site-packages', '/nix/store/h9p15gwzklywaisby8bmlf8sgc2gfjw8-python3.12-setuptools-75.8.0/lib/python3.12/site-packages', '/nix/store/magmlnmrha78z120nka6l0wdn65ssayl-python3.12-pytz-2024.2/lib/python3.12/site-packages', '/nix/store/v9lal1qd66kc3ajhnz8nrqa17k1aw8yf-python3.12-qscintilla-qt5-2.14.1/lib/python3.12/site-packages', '/nix/store/yj2glvvhg52j9skh2s6bynmnqh6swxyv-python3.12-dbus-python-1.3.2/lib/python3.12/site-packages', '/nix/store/6vkp6j4lg33w3ggm1jnr5zxzxz057wzj-python3.12-pyqt5-sip-12.15.0/lib/python3.12/site-packages', '/nix/store/26yi95240650jxp5dj78xzch70i1kzlz-python3-3.12.9/lib/python312.zip', '/nix/store/26yi95240650jxp5dj78xzch70i1kzlz-python3-3.12.9/lib/python3.12', '/nix/store/26yi95240650jxp5dj78xzch70i1kzlz-python3-3.12.9/lib/python3.12/lib-dynload', '/nix/store/26yi95240650jxp5dj78xzch70i1kzlz-python3-3.12.9/lib/python3.12/site-packages']
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.75, NixOS, 24.11 (Vicuna), 24.11.20250204.030ba19`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos-23.05, nixos-hardware"`
 - channels(imincik): `"home-manager-23.05.tar.gz, nixos-23.05"`
 - nixpkgs: `/nix/store/f30jn7l0bf7a01qj029fq55i466vmnkh-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/390113
