From: "Peter-Flynn" <Peter-Flynn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-upgrade.service and nixos-rebuild-switch-configuration.service (system.autoUpgrade) hang and do not exit
Date: Thu, 24 Oct 2024 20:59:22 +0000
Message-ID: <347315.c2436327867@nixpkgs.nixlore.dev>
In-Reply-To: <347315@nixpkgs.nixlore.dev>
References: <347315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347315#issuecomment-2436327867
X-GitHub-Login: Peter-Flynn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Identical symptoms when using the AWS EC2 rebuild services. Hangs on the rebuild called at boot, but works just fine when called manually.
