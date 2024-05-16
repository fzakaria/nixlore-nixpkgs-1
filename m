From: "alex-fu27" <alex-fu27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_VST2_plugins_from_nixpkgs_can=E2=80=99t_be_opened_in_Ardour?=
Date: Thu, 16 May 2024 04:08:27 +0000
Message-ID: <310307.c2113987209@nixpkgs.nixlore.dev>
In-Reply-To: <310307@nixpkgs.nixlore.dev>
References: <310307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310307#issuecomment-2113987209
X-GitHub-Login: alex-fu27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs patches Ardour to find other plugin types, but I think i've added `~/.nix-profile/lib/vst` to the plugin search path manually.
