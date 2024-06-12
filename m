From: "name-snrl" <name-snrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: where_is_my_sddm theme not being used despite being set.
Date: Wed, 12 Jun 2024 06:04:27 +0000
Message-ID: <319181.c2162172708@nixpkgs.nixlore.dev>
In-Reply-To: <319181@nixpkgs.nixlore.dev>
References: <319181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319181#issuecomment-2162172708
X-GitHub-Login: name-snrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So I don't know what the issue could be

The problem is on the theme or sddm side, so I think the issue can be closed.

Anyway, I tried to solve this problem once, but it seems qt5 qml libs work a bit differently or smt. Also, before a number of patches, the problem occurred on first logging into a new system (if you run `nix run .#nixosConfigurations.<HOSTNAME>.config.system.build.vm` for example). You can start here, unfortunately that's all I can help you with:

https://github.com/stepanzubkov/where-is-my-sddm-theme/blob/bdde61b875bcf7321d00b38049cb564250cb0a8c/where_is_my_sddm_theme_qt5/Main.qml#L235-L236
