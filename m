From: "IogaMaster" <IogaMaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update arduino-ide
Date: Thu, 22 Feb 2024 18:10:11 +0000
Message-ID: <290667.r1896575245@nixpkgs.nixlore.dev>
In-Reply-To: <290667@nixpkgs.nixlore.dev>
References: <290667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290667#pullrequestreview-1896575245
X-GitHub-Login: IogaMaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for contributing to nixpkgs, a few changes are required.

## Commit Format
Update commits need to be formatted as follows:
`pkg-name: old -> new` 

For this pr:
`arduino-ide: 2.2.1 -> 2.3.0`

## Updating the source
It is not enough just to update the version. Nixpkgs pins all fetches with a hash, to insure reproducability.

So please update the [hash](https://github.com/NixOS/nixpkgs/pull/290667/files#diff-ea5514ed1f253a3cf0fed7ee06fc81a12c57b3c259179fb8d40dab61c46b650fR12).
This can be done in a few ways, the easiest of which is to make the hash a blank string.
Then nix will tell you what hash to use instead, when you build the package.
