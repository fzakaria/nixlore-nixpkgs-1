From: "nezia1" <nezia1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gnome/gcr-ssh-agent: init
Date: Mon, 02 Jun 2025 18:05:25 +0000
Message-ID: <379731.rc2121829070@nixpkgs.nixlore.dev>
In-Reply-To: <379731.rc2121809334@nixpkgs.nixlore.dev>
References: <379731@nixpkgs.nixlore.dev> <379731.rc2121809334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379731#discussion_r2121829070
X-GitHub-Login: nezia1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gcr/4.nix b/pkgs/development/libraries/gcr/4.nix

Oh. The `bin` output is default on `gcr_4`, hence why it does not provide the service. We need to use `gcr_4.out` instead as the default package (not sure why `bin` is the default here, but I don't wanna touch it not to break any other packages).
