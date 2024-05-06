From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/k3s: add `registries` option
Date: Mon, 06 May 2024 08:11:16 +0000
Message-ID: <292023.c2095419030@nixpkgs.nixlore.dev>
In-Reply-To: <292023@nixpkgs.nixlore.dev>
References: <292023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292023#issuecomment-2095419030
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the test uses [one image](https://github.com/NixOS/nixpkgs/blob/7eb1e9bf0a8e2ce3f553e61c8c7b4a5afcd40d9c/nixos/tests/k3s/multi-node.nix#L7-L12) that's [loaded individually to each node](https://github.com/NixOS/nixpkgs/blob/7eb1e9bf0a8e2ce3f553e61c8c7b4a5afcd40d9c/nixos/tests/k3s/multi-node.nix#L150-L152).

Maybe you can enable image sharing and load the pause image only to one node? That should test this implicitly.
