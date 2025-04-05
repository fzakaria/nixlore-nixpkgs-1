From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beeref: init at 0.3.3
Date: Sat, 05 Apr 2025 11:18:51 +0000
Message-ID: <324581.c2780669926@nixpkgs.nixlore.dev>
In-Reply-To: <324581@nixpkgs.nixlore.dev>
References: <324581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324581#issuecomment-2780669926
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not sure how to make these work with finalAttrs for self referencing:
```console
error: expected a set but found a function: «lambda @ /home/annaaurora/development/nixpkgs/pkgs/development/python-modules/rectangle-packer/default.nix:8:21»
```
