From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/suricata: init module
Date: Thu, 25 Jul 2024 06:33:54 +0000
Message-ID: <313671.c2249563532@nixpkgs.nixlore.dev>
In-Reply-To: <313671@nixpkgs.nixlore.dev>
References: <313671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313671#issuecomment-2249563532
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For whatever reason, the formatting check fails, even though the files are formated as required by the rfc. If I run `nixfmt 'nixos/modules/services/networking/suricata/default.nix' 'nixos/modules/services/networking/suricata/settings.nix' 'nixos/tests/suricata.nix'` nothing happens...
