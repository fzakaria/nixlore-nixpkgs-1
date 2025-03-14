From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mudlet: 4.17.2 -> 4.19.1
Date: Fri, 14 Mar 2025 22:19:37 +0000
Message-ID: <389652.c2725898265@nixpkgs.nixlore.dev>
In-Reply-To: <389652@nixpkgs.nixlore.dev>
References: <389652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389652#issuecomment-2725898265
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofborg hit a different error for Darwin:

    > /tmp/nix-build-mudlet-4.19.1.drv-0/source/src/sparkleupdater.mm:23:9: fatal error: 'Sparkle/Sparkle.h' file not found
       >    23 | #import <Sparkle/Sparkle.h>
       >       |         ^~~~~~~~~~~~~~~~~~~
       > 1 error generated.
