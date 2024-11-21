From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] various: fix build with GCC 14
Date: Thu, 21 Nov 2024 22:42:31 +0000
Message-ID: <357774.c2492504952@nixpkgs.nixlore.dev>
In-Reply-To: <357774@nixpkgs.nixlore.dev>
References: <357774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357774#issuecomment-2492504952
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * The cdrtools author passed away; I believe https://codeberg.org/schilytools/schilytools is a maintained fork. However it has a somewhat controversial and iffy licensing situation; IIRC we have a bunch of stuff depending on it that probably ought not to. @fabianhjr do I recall correctly that you had a PR to remove at least one use of it?


If I remember correctly I changed rhythmbox from brasero to brasero-unwrapped. (Which doesn't depend on cdrtools but brasero wraped does)

EDIT: https://github.com/NixOS/nixpkgs/pull/345381
