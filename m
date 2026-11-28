From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] telegram-mac-bin: init at 13.4.0.283679
Date: Sat, 28 Nov 2026 01:02:57 +0000
Message-ID: <403243.rc4724775366@nixpkgs.nixlore.dev>
In-Reply-To: <403243.patch.0dac36987704@nixpkgs.nixlore.dev>
References: <403243@nixpkgs.nixlore.dev> <403243.patch.0dac36987704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403243#discussion_r4724775366
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/telegram-mac-bin/package.nix b/pkgs/by-name/te/telegram-mac-bin/package.nix

Is this necessary?  If not, please remove and try not to modify the standard environment unless it's necessary.
