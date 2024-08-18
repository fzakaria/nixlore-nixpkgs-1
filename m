From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/streamcontroller: init, streamcontroller: init at 1.5.0-beta.6-unstable-2024-08-13, pythonPackages.usb-monitor: init at 1.21
Date: Sun, 18 Aug 2024 08:46:50 +0000
Message-ID: <335545.c2295181217@nixpkgs.nixlore.dev>
In-Reply-To: <335545@nixpkgs.nixlore.dev>
References: <335545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335545#issuecomment-2295181217
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ebdavison @coreyoconnor @ciferkey @ulrikstrid would you mind to help test this PR?

To test this PR, please set `streamdeck-ui.enable = false;` (or remove it), and add `streamcontroller.enable = true;` instead. The program's name is `streamcontroller`, a `.desktop` entry is also available for launching from GUI.
