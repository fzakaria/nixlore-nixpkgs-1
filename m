From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opengist: 1.8.3 -> 1.8.4
Date: Wed, 18 Dec 2024 11:53:00 +0000
Message-ID: <365507.c2551127088@nixpkgs.nixlore.dev>
In-Reply-To: <365507@nixpkgs.nixlore.dev>
References: <365507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365507#issuecomment-2551127088
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looked for `/etc/protocols` in nixpkgs, there are several occurrences of it, but they all seem to be workarounds for linux. eg. https://github.com/NixOS/nixpkgs/blob/a98c720fb6ea7fab4c5741781a3d7e9d2318224e/pkgs/development/python-modules/eventlet/default.nix#L48-L57

they disable checks for darwin. so I did the same, disabled check for darwin.
