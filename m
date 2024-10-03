From: "eamonno" <eamonno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: Elixir OTP varients
Date: Thu, 03 Oct 2024 14:31:41 +0000
Message-ID: <346181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346181
X-GitHub-Login: eamonno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

There already exist Elixir packages, however some use cases require Elixir versions compiled against specific OTP packages. A specific example is for building Nerves projects where the ssh functionality often requires the version of OTP on the host machine match that of the firmware on the target for connection. This request is that where for example you currently have:

elixir_1_17

You would instead have:

elixir_1_17 (the current OTP 25 version)
elixir_1_17_otp_25 (same as current version)
elixir_1_17_otp_26 (compiled against OTP 26)
elixir_1_17_otp_27 (compiled against OTP 27)

Looking at the existing scripts for Elixir the OTP version is already passed as a parameter, if it's possible to emit multiple versions for each variant of Elixir that would be great. Probably it makes sense for each version to be built against whatever OTP varients are released during it's supported lifetime. For most releases this seems to be 3 versions of OTP.

**Metadata**

* homepage URL: elixir-lang.org
* source URL: https://github.com/elixir-lang/elixir
* license: apache2
* platforms: linux, macos, windows and various smaller platforms

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/346181
