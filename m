From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-zulip-bridge: init at 0.4.1
Date: Wed, 11 Sep 2024 16:49:06 +0000
Message-ID: <337953.rc1755162757@nixpkgs.nixlore.dev>
In-Reply-To: <337953.patch.032ac734392b@nixpkgs.nixlore.dev>
References: <337953@nixpkgs.nixlore.dev> <337953.patch.032ac734392b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337953#discussion_r1755162757
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zulip-emoji-mapping/default.nix b/pkgs/development/python-modules/zulip-emoji-mapping/default.nix

You can delete this whole file. Since this is only used as an app and not imported into other code, we don't need the Python module (only the app in pkgs/by-name).
