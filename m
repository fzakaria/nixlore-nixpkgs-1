From: "codgician" <codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: prl-tools for Parallels 20 upon upgrade attempt from NixOS 24.05 to 24.11
Date: Thu, 12 Dec 2024 04:16:11 +0000
Message-ID: <364391.c2537777059@nixpkgs.nixlore.dev>
In-Reply-To: <364391@nixpkgs.nixlore.dev>
References: <364391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364391#issuecomment-2537777059
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Duplicate of #357917

The latest prl-tools does not support kernel version 6.11+, and requires an upstream fix from Parallels.

Or you could apply a custom patch, refering: https://github.com/NixOS/nixpkgs/pull/360709#issuecomment-2511643874
