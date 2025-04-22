From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] redis: 7.2.7 -> 7.4.2
Date: Tue, 22 Apr 2025 08:33:14 +0000
Message-ID: <399462.c2820578158@nixpkgs.nixlore.dev>
In-Reply-To: <399462@nixpkgs.nixlore.dev>
References: <399462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399462#issuecomment-2820578158
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Valkey already exists as a package and it's not redis if it's supposed to be a hard fork. Switching to a less maintained fork doesn't sound like the best idea to me, but maybe that's because I don't see a problem with their licensing. Big companies should not be able to just profit off of FLOSS software and not give back anything.
Will rebase this after https://github.com/NixOS/nixpkgs/pull/400776
