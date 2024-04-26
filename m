From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moneydance: 2023.3_5064 -> 2024.1_5118
Date: Fri, 26 Apr 2024 18:40:55 +0000
Message-ID: <306372.c2079940922@nixpkgs.nixlore.dev>
In-Reply-To: <306372@nixpkgs.nixlore.dev>
References: <306372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306372#issuecomment-2079940922
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Many other JavaFX applications have this setting. I don't know why it's not the default, but I do know that "looks gross by default" -- and it does! -- is pretty bad.

- [`pkgs/applications/editors/bluej/default.nix`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/bluej/default.nix), with that line last changed in revision ef8929e62cba1
- [`pkgs/applications/editors/greenfoot/default.nix`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/greenfoot/default.nix), with that line last changed in revision 11e7a4161fc41
- [`pkgs/applications/editors/netbeans/default.nix`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/netbeans/default.nix), with that line last changed in revision 9162925dc4e26
- [`pkgs/applications/finance/irpf/default.nix`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/finance/irpf/default.nix), with that line last changed in revision 899f1131d406e
- [`pkgs/applications/graphics/processing/default.nix`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/graphics/processing/default.nix), with that line last changed in revision 68ef099f53431
- [`pkgs/applications/misc/freeplane/default.nix`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/misc/freeplane/default.nix), with that line last changed in revision c2805bddc1649
- [`pkgs/applications/misc/ganttproject-bin/default.nix`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/misc/ganttproject-bin/default.nix), with that line last changed in revision 6932d934a24ca
- [`pkgs/applications/office/docear/default.nix`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/office/docear/default.nix), with that line last changed in revision bc0d605cf19ce
- [`pkgs/applications/office/ib/tws/default.nix`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/office/ib/tws/default.nix), with that line last changed in revision 95db340fd0b0d
- [`pkgs/applications/science/engineering/brmodelo/default.nix`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/science/engineering/brmodelo/default.nix), with that line last changed in revision 7203cae13b74e
- [`pkgs/applications/science/engineering/jflap/default.nix`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/science/engineering/jflap/default.nix), with that line last changed in revision 877edc57d5680
- [`pkgs/applications/science/logic/workcraft/default.nix`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/science/logic/workcraft/default.nix), with that line last changed in revision 42368e23f595d
- [`pkgs/development/interpreters/kamilalisp/default.nix`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/kamilalisp/default.nix), with that line last changed in revision 447099ec5d684
- [`pkgs/tools/security/cie-middleware-linux/default.nix`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/security/cie-middleware-linux/default.nix), with that line last changed in revision 4862363a179e6

Here are a couple PRs adding antialiasing to packages:
- https://github.com/NixOS/nixpkgs/pull/54536
- https://github.com/NixOS/nixpkgs/pull/119817
