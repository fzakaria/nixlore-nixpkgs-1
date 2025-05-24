From: "nezia1" <nezia1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gnome/gcr-ssh-agent: init
Date: Sat, 24 May 2025 08:27:22 +0000
Message-ID: <379731.c2906627160@nixpkgs.nixlore.dev>
In-Reply-To: <379731@nixpkgs.nixlore.dev>
References: <379731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379731#issuecomment-2906627160
X-GitHub-Login: nezia1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I changed the PR title, but as the PR body suggests, gcr is expected to supercede gnome-keyring, so why haven't we replaced bits of services.gnome-keyring.enable with gcr?

Should we replace `gnome-keyring.enable` completely?

We could just alias the option and make it point to the gcr
