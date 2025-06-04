From: "LemmusLemmus" <LemmusLemmus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_nixos/xdg.portal_and_hyprland:_No_such_interface_=E2=80=9Co?= =?utf-8?q?rg.freedesktop.portal.FileChooser=E2=80=9D_on_object_at_path_/o?= =?utf-8?q?rg/freedesktop/portal/desktop?=
Date: Wed, 04 Jun 2025 22:06:15 +0000
Message-ID: <411855.c2941706783@nixpkgs.nixlore.dev>
In-Reply-To: <411855@nixpkgs.nixlore.dev>
References: <411855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411855#issuecomment-2941706783
X-GitHub-Login: LemmusLemmus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might not be the solution to the issue, but just in case it is:
_If_ you are using Hyprland with home manager, make sure that `xdg.portal` is configured only in home manager and not in e.g. `configuration.nix`. (I have made this mistake, but it worked well until NixOS 25.05).
