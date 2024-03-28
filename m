From: "Rucadi" <Rucadi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvscode-server: 1.85.1 -> 1.87.1
Date: Thu, 28 Mar 2024 17:49:46 +0000
Message-ID: <298305.c2025789945@nixpkgs.nixlore.dev>
In-Reply-To: <298305@nixpkgs.nixlore.dev>
References: <298305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298305#issuecomment-2025789945
X-GitHub-Login: Rucadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe it's a bug in openvscode ?

It seems like it's a bug with ffi-napi, which seems to be already being tracked here: https://github.com/nodejs/node/issues/52240 (I'm not a javascript guy, so I'm only guessing)

Probably could make sense to revert the PR https://github.com/NixOS/nixpkgs/pull/299328 ?

This may not be the only package affected.
