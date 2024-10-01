From: "expenses" <expenses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadps4: init at 0.3.0-unstable-2024-10-13
Date: Tue, 01 Oct 2024 02:27:41 +0000
Message-ID: <340215.c2384655837@nixpkgs.nixlore.dev>
In-Reply-To: <340215@nixpkgs.nixlore.dev>
References: <340215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340215#issuecomment-2384655837
X-GitHub-Login: expenses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/shadps4-emu/shadPS4/issues/1042 has been merged so that first patch can be removed. For Bloodborne specifically you probably want to include https://github.com/shadps4-emu/shadPS4/pull/1146, but shadps4 development is happening so quickly that it might make more sense not to include any patches with this derivation and let people use `overrideAttrs` to point to their own sources.

(at least until things get more stable)
