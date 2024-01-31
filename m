From: "ca5ua1" <ca5ua1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_request:_rocmPackages.hipblas_5.7.1_=E2=86=92_6.0.0?=
Date: Wed, 31 Jan 2024 13:53:46 +0000
Message-ID: <285279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285279
X-GitHub-Login: ca5ua1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: rocmPackages.hipblas
- Latest released version: 6.0.0? [hipBLAS 2.0.0 for ROCm 6.0.0](https://github.com/ROCm/hipBLAS/releases/tag/rocm-6.0.0)

- Current version on the unstable channel: 5.7.1
- Current version on the stable/release channel: 5.7.1

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

Well, there is https://github.com/NixOS/nixpkgs/issues/197885 and there was acknowledgement of
> ROCm 6.0.0 has been released.

And I guess it's **pretty** relevant.

Also worth to mention that I create this issue because [Ollama's update](https://github.com/NixOS/nixpkgs/issues/280030) needs `libhipblas.so.2` library.

**Notify maintainers**
@Madouura
@Flakebi

-----

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/285279
