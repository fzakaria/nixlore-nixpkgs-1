From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: split -lib and -dev outputs cleanly
Date: Mon, 20 May 2024 16:12:02 +0000
Message-ID: <294504.c2120765306@nixpkgs.nixlore.dev>
In-Reply-To: <294504@nixpkgs.nixlore.dev>
References: <294504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294504#issuecomment-2120765306
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding https://github.com/NixOS/nixpkgs/pull/294504#issuecomment-2120228262:

> I'm heavily leaning to keeping it simple and just adding the alias to always point to the latest postgresql version.

I removed the symlink approach again and went back to the simple alias in the latest rebase.

Also added a few code comments regarding the earlier review comments (marked as resolved).
