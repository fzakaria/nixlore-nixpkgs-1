From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Forgejo: locales are missing from the source tree
Date: Wed, 19 Mar 2025 12:25:30 +0000
Message-ID: <390590.c2736452754@nixpkgs.nixlore.dev>
In-Reply-To: <390590@nixpkgs.nixlore.dev>
References: <390590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390590#issuecomment-2736452754
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@emilylange](https://github.com/emilylange?rgh-link-date=2025-03-19T11%3A50%3A09.000Z) I am moving all my apps to some dir like '/{zfs-pool}/apps/appname' for backup. so may be I need to change related ROOT in such service? Thank you for your help.

Just (bind?) mount your ZFS dataset on top of the state directory in that case.
