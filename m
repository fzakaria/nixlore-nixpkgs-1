From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: allow commandLineArgs to be set
Date: Thu, 08 May 2025 03:37:21 +0000
Message-ID: <405004.c2861612217@nixpkgs.nixlore.dev>
In-Reply-To: <405004@nixpkgs.nixlore.dev>
References: <405004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405004#issuecomment-2861612217
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested with `nix run --impure --expr '(builtins.getFlake "github:nixos/nixpkgs/refs/pull/405004/merge").legacyPackages."${builtins.currentSystem}".code-cursor.override { commandLineArgs = "--password-store=gnome-libsecret"; }'`
