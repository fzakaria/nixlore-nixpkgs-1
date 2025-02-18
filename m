From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] systemd: make systemd-ssh-generator work
Date: Tue, 18 Feb 2025 18:56:55 +0000
Message-ID: <372979.c2666639170@nixpkgs.nixlore.dev>
In-Reply-To: <372979@nixpkgs.nixlore.dev>
References: <372979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372979#issuecomment-2666639170
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should probably rename `programs.ssh.enableSystemdSshProxy` to `programs.ssh.systemd-ssh-proxy.enable`, that looks a lot better
