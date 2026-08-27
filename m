From: "BreathOfArsenic" <BreathOfArsenic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fiji/ImageJ crashing with File > Open
Date: Thu, 27 Aug 2026 23:40:01 +0000
Message-ID: <370030.c5446510158@nixpkgs.nixlore.dev>
In-Reply-To: <370030@nixpkgs.nixlore.dev>
References: <370030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370030#issuecomment-5446510158
X-GitHub-Login: BreathOfArsenic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-shell -E 'with import <nixpkgs> {}; mkShell { buildInputs = [ gsettings-desktop-schemas gtk3 glib ]; shellHook = "export XDG_DATA_DIRS=$GSETTINGS_SCHEMAS_PATH"; }' --run "fiji --debug"`

running it that way fixes the issue for me
