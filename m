From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker socket location in /run/user?
Date: Tue, 14 Nov 2023 13:36:42 +0000
Message-ID: <265419.c1810219125@nixpkgs.nixlore.dev>
In-Reply-To: <265419@nixpkgs.nixlore.dev>
References: <265419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265419#issuecomment-1810219125
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You may take a look at `nixos/modules/virtualisation/docker-rootless.nix`, so docker rootless does not support being run as, root, which causes the issue.
