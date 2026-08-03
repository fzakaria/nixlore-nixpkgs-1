From: "MatthieuBarthel" <MatthieuBarthel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postal: init at 3.5.0; nixos/postal: init module
Date: Mon, 03 Aug 2026 13:38:16 +0000
Message-ID: <388939.rc3704382693@nixpkgs.nixlore.dev>
In-Reply-To: <388939.rc3616909621@nixpkgs.nixlore.dev>
References: <388939@nixpkgs.nixlore.dev> <388939.rc3616909621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388939#discussion_r3704382693
X-GitHub-Login: MatthieuBarthel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postal.nix b/nixos/modules/services/mail/postal.nix

Modular services looks really cool. I had a quick look, two of four services seems not convertible:
- `postal-worker@` allow multiple workers using systemd template unit
- `postal-update` is a oneshot

Is that a blocker?
