From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] {edencommon,fb303,fbthrift,fizz,folly,mvfst,wangle,watchman}: nixfmt
Date: Thu, 10 Oct 2024 02:14:03 +0000
Message-ID: <347352.c2403768205@nixpkgs.nixlore.dev>
In-Reply-To: <347352@nixpkgs.nixlore.dev>
References: <347352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347352#issuecomment-2403768205
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @AndersonTorres I'm not sure I can do that due to the apple_sdk.callPackage in the all-packages.nix as they require the newer macOS sdk

`apple_sdk.callPackage` hasn't been required for some time, now. Just use `overrideSDK` if you really need a darwin specific stdenv for darwin.
