From: "neilg" <neilg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python312Packages.pyheif
Date: Sat, 19 Apr 2025 12:38:51 +0000
Message-ID: <400064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400064
X-GitHub-Login: neilg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

`nix build github:NixOS/nixpkgs#python312Packages.pyheif`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/295044316

### Relevant log output

```console
last 25 log lines:
       > ERROR tests/test_read.py::test_check_heif_properties[heif_file41] - ffi.error: struct heif_decoding_options: wrong total size (cdef says 72, bu...
       > ERROR tests/test_read.py::test_read_exif_metadata[heif_file41] - ffi.error: struct heif_decoding_options: wrong total size (cdef says 72, bu...
       > ERROR tests/test_read.py::test_read_icc_color_profile[heif_file41] - ffi.error: struct heif_decoding_options: wrong total size (cdef says 72, bu...
       > ERROR tests/test_read.py::test_read_pillow_frombytes[heif_file41] - ffi.error: struct heif_decoding_options: wrong total size (cdef says 72, bu...
       > ERROR tests/test_read.py::test_check_heif_properties[heif_file42] - ffi.error: struct heif_decoding_options: wrong total size (cdef says 72, bu...
       > ERROR tests/test_read.py::test_read_exif_metadata[heif_file42] - ffi.error: struct heif_decoding_options: wrong total size (cdef says 72, bu...
       > ERROR tests/test_read.py::test_read_icc_color_profile[heif_file42] - ffi.error: struct heif_decoding_options: wrong total size (cdef says 72, bu...
       > ERROR tests/test_read.py::test_read_pillow_frombytes[heif_file42] - ffi.error: struct heif_decoding_options: wrong total size (cdef says 72, bu...
       > ERROR tests/test_read.py::test_check_heif_properties[heif_file43] - ffi.error: struct heif_decoding_options: wrong total size (cdef says 72, bu...
       > ERROR tests/test_read.py::test_read_exif_metadata[heif_file43] - ffi.error: struct heif_decoding_options: wrong total size (cdef says 72, bu...
       > ERROR tests/test_read.py::test_read_icc_color_profile[heif_file43] - ffi.error: struct heif_decoding_options: wrong total size (cdef says 72, bu...
       > ERROR tests/test_read.py::test_read_pillow_frombytes[heif_file43] - ffi.error: struct heif_decoding_options: wrong total size (cdef says 72, bu...
       > ERROR tests/test_read.py::test_check_heif_properties[heif_file44] - ffi.error: struct heif_decoding_options: wrong total size (cdef says 72, bu...
       > ERROR tests/test_read.py::test_read_exif_metadata[heif_file44] - ffi.error: struct heif_decoding_options: wrong total size (cdef says 72, bu...
       > ERROR tests/test_read.py::test_read_icc_color_profile[heif_file44] - ffi.error: struct heif_decoding_options: wrong total size (cdef says 72, bu...
       > ERROR tests/test_read.py::test_read_pillow_frombytes[heif_file44] - ffi.error: struct heif_decoding_options: wrong total size (cdef says 72, bu...
       > ERROR tests/test_read.py::test_check_heif_properties[heif_file45] - ffi.error: struct heif_decoding_options: wrong total size (cdef says 72, bu...
       > ERROR tests/test_read.py::test_read_exif_metadata[heif_file45] - ffi.error: struct heif_decoding_options: wrong total size (cdef says 72, bu...
       > ERROR tests/test_read.py::test_read_icc_color_profile[heif_file45] - ffi.error: struct heif_decoding_options: wrong total size (cdef says 72, bu...
       > ERROR tests/test_read.py::test_read_pillow_frombytes[heif_file45] - ffi.error: struct heif_decoding_options: wrong total size (cdef says 72, bu...
       > ERROR tests/test_read.py::test_check_heif_properties[heif_file46] - ffi.error: struct heif_decoding_options: wrong total size (cdef says 72, bu...
       > ERROR tests/test_read.py::test_read_exif_metadata[heif_file46] - ffi.error: struct heif_decoding_options: wrong total size (cdef says 72, bu...
       > ERROR tests/test_read.py::test_read_icc_color_profile[heif_file46] - ffi.error: struct heif_decoding_options: wrong total size (cdef says 72, bu...
       > ERROR tests/test_read.py::test_read_pillow_frombytes[heif_file46] - ffi.error: struct heif_decoding_options: wrong total size (cdef says 72, bu...
       > =========== 145 failed, 57 passed, 16 warnings, 188 errors in 3.73s ============
```

### Additional context

Full log attached.

[pyheif_build.log](https://github.com/user-attachments/files/19821163/pyheif_build.log)

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.2, NixOS, 25.05 (Warbler), 25.05.20250412.2631b0b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.1`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/5ds20jm3x2s4z7wn3581r6lc9ybmh45b-source`


### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/400064
