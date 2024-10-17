From: "maltalef101" <maltalef101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-upgrade.service and nixos-rebuild-switch-configuration.service (system.autoUpgrade) hang and do not exit
Date: Thu, 17 Oct 2024 04:53:54 +0000
Message-ID: <347315.c2418495896@nixpkgs.nixlore.dev>
In-Reply-To: <347315@nixpkgs.nixlore.dev>
References: <347315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347315#issuecomment-2418495896
X-GitHub-Login: maltalef101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I've encountered the same issue myself. On a flake based system config, I cannot complete a test rebuild because the transitive `nixos-rebuild-switch-to-configuration` service does not exit, so stuff like Getty doesn't start and the system is in an unusable state. I am on unstable.
