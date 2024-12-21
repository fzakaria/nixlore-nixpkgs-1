From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] buildPythonPackage, buildPythonApplication: support `__structuredAttrs = true`
Date: Sat, 21 Dec 2024 12:57:30 +0000
Message-ID: <347194.rc1894624052@nixpkgs.nixlore.dev>
In-Reply-To: <347194.rc1894608469@nixpkgs.nixlore.dev>
References: <347194@nixpkgs.nixlore.dev> <347194.rc1894608469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347194#discussion_r1894624052
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md

Addressed.

The demo packages are now `python3Packages.conda` and `python3Packages.tensorflow` to demonstrate the necessary changes to the `makeWrapperArgs` and `setupPyGlobalFlags` attributes.

I also split the documentation changes and appended them to the corresponding changes to `pytestCheckHook` and `unittestCheckHook.` The `makeWrapperArgs` behaviour documentation gets its own commit.
