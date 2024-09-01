From: "DarkKronicle" <DarkKronicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nushellPlugins.dbus: init at 0.10.0
Date: Sun, 01 Sep 2024 17:09:05 +0000
Message-ID: <333053.c2323428521@nixpkgs.nixlore.dev>
In-Reply-To: <333053@nixpkgs.nixlore.dev>
References: <333053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333053#issuecomment-2323428521
X-GitHub-Login: DarkKronicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased and updated to use the newer nushell version. ~~Added IOKit for Darwin because it failed to build, not sure if it needs CoreFoundation or Foundation.~~

EDIT: looks like it all builds now
