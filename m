From: "nezia1" <nezia1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gnome/gcr-ssh-agent: init
Date: Sat, 24 May 2025 09:12:02 +0000
Message-ID: <379731.c2906679524@nixpkgs.nixlore.dev>
In-Reply-To: <379731@nixpkgs.nixlore.dev>
References: <379731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379731#issuecomment-2906679524
X-GitHub-Login: nezia1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I completely forgot about that. Yes, gcr actually only replaces the ssh component of `gnome-keyring`, so they're both complementary.

EDIT: Perhaps we'd want to make `gcr-ssh-agent.enable` default to `gnome-keyring.enable`, as removing ssh from the latter's build will break ssh for users (since it's now handled by gcr)
