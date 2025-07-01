From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rofi-{emoji,rbw}: move to pkgs/by-name, update and remove some antipatterns
Date: Tue, 01 Jul 2025 17:06:58 +0000
Message-ID: <410737.c3024867412@nixpkgs.nixlore.dev>
In-Reply-To: <410737@nixpkgs.nixlore.dev>
References: <410737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410737#issuecomment-3024867412
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ight, now that both `rofi-wayland` and `rofi-wayland-unwrapped` are just one-line overrides, should I move them both to `top-level/all-packages`? or to `by-name`?

upd: Will move all the overrides to `by-name`, draft until finished
