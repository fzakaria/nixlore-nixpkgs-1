From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conan: add xcrun to nativeCheckInputs on darwin
Date: Thu, 30 Nov 2023 15:44:02 +0000
Message-ID: <271116.c1834028886@nixpkgs.nixlore.dev>
In-Reply-To: <271116@nixpkgs.nixlore.dev>
References: <271116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271116#issuecomment-1834028886
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> conan: add xcrun to nativeCheckInputs on darwin

This is the "what".

> Add xcbuild.xcrun dependency to nativeCheckInputs of the conan package to fix a building failure on Darwin.
> 
> Fixes https://github.com/NixOS/nixpkgs/issues/271115

This is the "why". This should also be part of the commit message -- not just PR message. See https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#writing-good-commit-messages.
