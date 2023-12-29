From: "Silver-Golden" <Silver-Golden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: fix nginx routing to store and nix apps
Date: Fri, 29 Dec 2023 14:02:05 +0000
Message-ID: <277382.c1872112902@nixpkgs.nixlore.dev>
In-Reply-To: <277382@nixpkgs.nixlore.dev>
References: <277382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277382#issuecomment-1872112902
X-GitHub-Login: Silver-Golden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I copied the ``nextcloud.nix`` file locally, added ``disabledModules = [ "services/web-apps/nextcloud.nix" ];`` to disable the existing one and then imported that file.

Forms work as expected.
