From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: map kernel make flags to what zfs expects
Date: Thu, 28 Aug 2025 08:27:18 +0000
Message-ID: <408433.c3232475763@nixpkgs.nixlore.dev>
In-Reply-To: <408433@nixpkgs.nixlore.dev>
References: <408433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408433#issuecomment-3232475763
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> you need to set `CC` for zfs to what `HOSTCC` was.

Won't that be configured correctly by `AC_PROG_CC`?
