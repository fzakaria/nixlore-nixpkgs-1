From: "mrVanDalo" <mrVanDalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] photoprism: 250321-57590c48b -> 250426-27ec7a128
Date: Wed, 29 Oct 2025 20:32:39 +0000
Message-ID: <407100.c3463840928@nixpkgs.nixlore.dev>
In-Reply-To: <407100@nixpkgs.nixlore.dev>
References: <407100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407100#issuecomment-3463840928
X-GitHub-Login: mrVanDalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request breaks the [nixosTest.photoprism](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/photoprism.nix#L13)

```
error: A definition for option `nodes.machine.services.photoprism.passwordFile' is not of type `null or absolute path not in the Nix store'. Definitionvalues:
```
