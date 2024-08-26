From: "oneingan" <oneingan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tvheadend: 4.2.8 -> 4.3-unstable-2024-08-04
Date: Mon, 26 Aug 2024 19:21:08 +0000
Message-ID: <332259.c2310908045@nixpkgs.nixlore.dev>
In-Reply-To: <332259@nixpkgs.nixlore.dev>
References: <332259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332259#issuecomment-2310908045
X-GitHub-Login: oneingan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Considering tvheadend is configured trough UI, but there is not a clear interface to edit the XML configuration files that UI generates I consider a migration path will be difficult to achieve.

I prefer we drop 4.2 and create a new namespace for 4.3~4.4.
