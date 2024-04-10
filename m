From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/paperless: refactor to use systemd LoadCredential, Switch to systemd.tmpfiles.settings
Date: Wed, 10 Apr 2024 21:26:46 +0000
Message-ID: <301771.c2048462692@nixpkgs.nixlore.dev>
In-Reply-To: <301771@nixpkgs.nixlore.dev>
References: <301771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301771#issuecomment-2048462692
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you rebase this to master to fix `nixosTests.paperless`?
Currently, dependency `python3.11-moto-5.0.3` fails to build.
