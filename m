From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonmail-bridge: 3.11.1 -> 3.12.0
Date: Wed, 03 Jul 2024 09:46:35 +0000
Message-ID: <324038.r2155985724@nixpkgs.nixlore.dev>
In-Reply-To: <324038@nixpkgs.nixlore.dev>
References: <324038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324038#pullrequestreview-2155985724
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Upstream's changelog appears (at a glance) representative of their commits. I built the new GUI with
```
nix build github:r-ryantm/nixpkgs/ad80e5dddd09089c708f65e159e92460975eb4fa#protonmail-bridge-gui
```
and manually tested the binary. It works and so does the new "Repair Bridge" button.

Reviewed-by: daniel-fahey <daniel-fahey@users.noreply.github.com>
