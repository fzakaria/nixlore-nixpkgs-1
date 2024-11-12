From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ngtcp2: switch to apple-sdk_11
Date: Tue, 12 Nov 2024 08:44:00 +0000
Message-ID: <355344.r2428882923@nixpkgs.nixlore.dev>
In-Reply-To: <355344@nixpkgs.nixlore.dev>
References: <355344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355344#pullrequestreview-2428882923
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

According to https://github.com/NixOS/nixpkgs/blob/master/doc/stdenv/platform-notes.chapter.md

> There are multiple versions of the SDK packages in Nixpkgs, but one is included by default in the stdenv. Usually, you don’t have to change or pick a different SDK. When in doubt, use the default.

> When determining whether to use a non-default SDK, consider the following:
>
> * Try building your derivation with the default SDK. If it works, you’re done.
> * If the package specifies a specific version, use that. See below for how to map Xcode version to SDK version.
> * If the package’s documentation indicates it supports optional features on newer SDKs, consider using the SDK that enables those features. If you’re not sure, use the default SDK.


Upstream does not require a specific apple SDK version, should use the default `apple-sdk`.

I've verified that it builds fine with default apple sdk on aarch64-darwin.
