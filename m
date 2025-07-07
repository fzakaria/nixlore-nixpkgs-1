From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/testing: Add `onVMHost` attribute to all tests
Date: Mon, 07 Jul 2025 20:19:33 +0000
Message-ID: <423276.c3046412491@nixpkgs.nixlore.dev>
In-Reply-To: <423276@nixpkgs.nixlore.dev>
References: <423276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423276#issuecomment-3046412491
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also I wonder how this "is for linux" comes into play.

Complete example:

```plain
nix build .#legacyPackages.aarch64-linux.podman.tests.oci-containers-podman.onVMHost.aarch64-darwin
```

> Am I going to think about anything "cross"

No. "VM Host" is one term here, and it's the same "host" as in `hostPkgs`. Not great, but no idea what else to call it, and changing `hostPkgs` would be a project, but I'm open to suggestions.
