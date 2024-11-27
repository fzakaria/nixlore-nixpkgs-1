From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: bitwarden-cli
Date: Wed, 27 Nov 2024 06:29:21 +0000
Message-ID: <339576.c2503013214@nixpkgs.nixlore.dev>
In-Reply-To: <339576@nixpkgs.nixlore.dev>
References: <339576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339576#issuecomment-2503013214
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [PR updating bitwarden-cli to 2024.11.0](https://github.com/NixOS/nixpkgs/pull/350601) has been merged.
While the original build error reported here seems to have been fixed, another build error occurring on `aarch64-darwin` still persists (see [this comment](https://github.com/NixOS/nixpkgs/pull/350601#issuecomment-2495120201) for details).
I tried adding `apple_sdk-11` as (native) build input, but it seems that isn't propagated far enough into the dependencies.
