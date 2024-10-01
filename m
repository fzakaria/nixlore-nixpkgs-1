From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: contour
Date: Tue, 01 Oct 2024 18:40:51 +0000
Message-ID: <345752.c2386710044@nixpkgs.nixlore.dev>
In-Reply-To: <345752@nixpkgs.nixlore.dev>
References: <345752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345752#issuecomment-2386710044
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package is at least one major version behind it seems. This seems to break any system that enables `environments.enableAllTerminfo` currently. 

This has also been broken for `aarch64` for a year https://github.com/NixOS/nixpkgs/issues/258515.
