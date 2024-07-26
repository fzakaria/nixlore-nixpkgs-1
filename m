From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] project-lemonlime: init at 0.3.5
Date: Fri, 26 Jul 2024 10:50:22 +0000
Message-ID: <329904.c2252500757@nixpkgs.nixlore.dev>
In-Reply-To: <329904@nixpkgs.nixlore.dev>
References: <329904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329904#issuecomment-2252500757
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Sigmanificient We should provide a way to user that make sure the compiler's path won't change. It won't detect PATH every time when started but just save them into a config file. It is in `~/.config/LemonLime/lemon.conf`

~For me, a warp shell is the best.~

It could be better if we can generate config file by nix. It should be included in home-manager.

Anyway, please support darwin as well.
