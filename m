From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] homebridge: init at 1.11.0; homebridge-config-ui-x: init at 5.1.0; nixos/homebridge: init
Date: Sun, 20 Jul 2025 10:33:24 +0000
Message-ID: <262427.c3094429445@nixpkgs.nixlore.dev>
In-Reply-To: <262427@nixpkgs.nixlore.dev>
References: <262427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262427#issuecomment-3094429445
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @JohnRTitor Made the changes you requested (description, removing with lib, and using default nodejs). I see in the nixpkgs-review, that the config ui package is failing on darwin, which is odd though since it builds on my aarch64-darwin machine.

Didn't it used to work on darwin at some point. Could you do a `git blame`?
