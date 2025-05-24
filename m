From: "nezia1" <nezia1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gnome/gcr-ssh-agent: init
Date: Sat, 24 May 2025 08:33:09 +0000
Message-ID: <379731.c2906631629@nixpkgs.nixlore.dev>
In-Reply-To: <379731@nixpkgs.nixlore.dev>
References: <379731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379731#issuecomment-2906631629
X-GitHub-Login: nezia1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps we could add a warning on `gnome-keyring.enable`, that the option will be replaced with the newer module in the future? Instead of fully deprecating it yet. 

As per upstream gcr, it has completely replaced gnome-keyring, so it'd make sense to inform the module users.
