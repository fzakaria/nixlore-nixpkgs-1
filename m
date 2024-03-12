From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The type for options.services.unbound.settings is too narrow
Date: Tue, 12 Mar 2024 09:35:46 +0000
Message-ID: <295126.c1991174598@nixpkgs.nixlore.dev>
In-Reply-To: <295126@nixpkgs.nixlore.dev>
References: <295126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295126#issuecomment-1991174598
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We probably need to add ``listOf (attrsOf validSettingsPrimitiveTypes)`` to https://github.com/NixOS/nixpkgs/blob/3030f185ba6a4bf4f18b87f345f104e6a6961f34/nixos/modules/services/networking/unbound.nix#L131
