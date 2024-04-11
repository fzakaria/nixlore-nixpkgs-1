From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/paperless: refactor to use systemd LoadCredential, Switch to systemd.tmpfiles.settings
Date: Thu, 11 Apr 2024 10:43:17 +0000
Message-ID: <301771.c2049411135@nixpkgs.nixlore.dev>
In-Reply-To: <301771@nixpkgs.nixlore.dev>
References: <301771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301771#issuecomment-2049411135
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `moto` build failure only appears when building `nixosTests.paperless` with https://github.com/NixOS/nix/pull/6530. It's unrelated to the rebase.
