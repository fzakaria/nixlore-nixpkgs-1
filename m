From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/virtualisation/amazon-init: userData script depends on multi-user.target but is also wanted by multi-user.target
Date: Tue, 13 May 2025 11:45:01 +0000
Message-ID: <406738.c2876180992@nixpkgs.nixlore.dev>
In-Reply-To: <406738@nixpkgs.nixlore.dev>
References: <406738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406738#issuecomment-2876180992
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Basically in general I'd say it's a bad idea to order anything after `amazon-init.service` . What are you trying to accomplish?
