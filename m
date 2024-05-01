From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] local-ai: 2.12.4 -> 2.13.0
Date: Wed, 01 May 2024 20:11:17 +0000
Message-ID: <307020.c2089059475@nixpkgs.nixlore.dev>
In-Reply-To: <307020@nixpkgs.nixlore.dev>
References: <307020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307020#issuecomment-2089059475
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I started to write the module to simplify the NixOS tests. I decided to have declarative modules, no state directory, and dynamic user.
I am not sure if this is a good decision for a NixOS module. When we move the NixOS module to nixos/, then the tests should move to nixos/tests/. I avoided it for now, to keep fast updates without backward compatibility issues.
We can face the mode after 24.05 was released.
