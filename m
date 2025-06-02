From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gnome/gcr-ssh-agent: init
Date: Mon, 02 Jun 2025 17:52:44 +0000
Message-ID: <379731.rc2121809334@nixpkgs.nixlore.dev>
In-Reply-To: <379731.patch.c69a7311f62e@nixpkgs.nixlore.dev>
References: <379731@nixpkgs.nixlore.dev> <379731.patch.c69a7311f62e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379731#discussion_r2121809334
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gcr/4.nix b/pkgs/development/libraries/gcr/4.nix

I am not seeing a systemd service file in the out path, you sure it provides a systemd service?
```
nix build nixpkgs#gcr_4 --print-out-paths 
```

Nothing in https://gitlab.gnome.org/GNOME/gcr either
