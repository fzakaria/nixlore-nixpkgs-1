From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fwupd: add missing lib.mkDefault for EspLocation
Date: Mon, 07 Jul 2025 15:34:19 +0000
Message-ID: <423231.c3045643281@nixpkgs.nixlore.dev>
In-Reply-To: <423231@nixpkgs.nixlore.dev>
References: <423231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423231#issuecomment-3045643281
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * The current implementation does not allow setting a user-defined value for `services.fwupd.daemonSettings.EspLocation`.

You can overwrite it with lib.mkForce but that shouldn't be required.

> too, but I am unsure how to do that yet, as my nix-foo is rather limited.

We probably need an assertion for that if there is no config check from upstream.

---

Please also rename the commit to match the commit format.
