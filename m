From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] unstableGitUpdater: Use stableVersion, update to new format, offer hardcoded 0 version
Date: Wed, 07 Feb 2024 08:00:05 +0000
Message-ID: <280501.c1931476696@nixpkgs.nixlore.dev>
In-Reply-To: <280501@nixpkgs.nixlore.dev>
References: <280501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280501#issuecomment-1931476696
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- this is scoped to unstableGitUpdater
- there are significantly more derivations(projects) with no tags, should we assume `hardcodeZeroVersion` as default.

as for repos with some tag
- maintainers of derivations opt in to fetch tags
- Or we pass version to updater, and updater will prepend that version
- if a derivation is using `unstableGitupdater`, maybe version is no longer relevant, and `0` is ok to use

@OPNA2608 what do you think ?
