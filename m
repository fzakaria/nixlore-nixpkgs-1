From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] unstableGitUpdater: Use stableVersion, update to new format, offer hardcoded 0 version
Date: Thu, 08 Feb 2024 10:14:42 +0000
Message-ID: <280501.c1933756447@nixpkgs.nixlore.dev>
In-Reply-To: <280501@nixpkgs.nixlore.dev>
References: <280501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280501#issuecomment-1933756447
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

5939aa6a9ca3f3478129a364452a4a3875dcc24f upgrades the shallow clone to a full clone in a last attempt to find a tag, then it gives up and goes with 0. For repos with unsuitable tags, `hardcodeZeroVersion` is still being used on a per-package basis.
