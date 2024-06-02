From: "nydragon" <nydragon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmuxPlugins.tmux-nova: init at 1.2.0
Date: Sun, 02 Jun 2024 12:23:00 +0000
Message-ID: <316457.rc1623399301@nixpkgs.nixlore.dev>
In-Reply-To: <316457.rc1623260832@nixpkgs.nixlore.dev>
References: <316457@nixpkgs.nixlore.dev> <316457.rc1623260832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316457#discussion_r1623399301
X-GitHub-Login: nydragon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix

The right file is now being set, but the theme does not start automatically.

On tmux start:

![image](https://github.com/NixOS/nixpkgs/assets/56591727/8b98809a-825e-426d-b1ae-9b150363262d)

When running nova.tmux manually

![image](https://github.com/NixOS/nixpkgs/assets/56591727/028837a8-5fb9-4d40-831f-5456636e47e5)
