From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/opengl: use systemd.tmpfiles.settings
Date: Thu, 06 Jun 2024 16:40:27 +0000
Message-ID: <317585.c2152963494@nixpkgs.nixlore.dev>
In-Reply-To: <317585@nixpkgs.nixlore.dev>
References: <317585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317585#issuecomment-2152963494
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How downstream modules use the systemd modules is not something I think the Systemd team needs to review. I have no problems with this change but I also don't have the capacity to review every nixos module that does something with systemd (which is basically every nixos module) so take my approval with a grain of salt.
